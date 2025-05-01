class Task < ApplicationRecord
    enum :status, { pending: 0, in_progress: 1, completed: 2 }
    # enum :status, [:pending, :in_progress, :completed]

    def human_status
        I18n.t("activerecord.attributes.task.status.#{status}")
    end
end
