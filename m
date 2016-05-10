From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: init at Debian version
Date: Tue, 10 May 2016 08:45:16 +0000
Message-ID: <15337.c218095311@nixpkgs.nixlore.dev>
In-Reply-To: <15337@nixpkgs.nixlore.dev>
References: <15337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15337#issuecomment-218095311
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think we should go for lesspipe.sh, as it offers more features and is easier to package (Arch Linux also packages lesspipe.sh in its community repo, so it probably has seen a bit of testing).

If you decide to go with lesspipe.sh, it should be installed as that; it's not a problem. It's good practice to stick with the names upstream prefers, when possible. It would be quite bad if the user came from debian and then their config for lesspipe would fail, not because the command isn't found, but because they're suddenly using a completely different program.
