final class PlayerStats {
    
    var nickname: String
    var level: Int
    var crashes: Int
    
    init(
        nickname: String,
        level: Int = 0,
        crashes: Int = 0
    )
    {
        self.nickname = nickname
        self.level = level
        self.crashes = crashes
    }
    
}
