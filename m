From: "aoqia194" <aoqia194@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: gpu process crashing on startup with amdgpu
Date: Sat, 26 Dec 2026 06:02:50 +0000
Message-ID: <605771.c8086130857@nixpkgs.nixlore.dev>
In-Reply-To: <605771@nixpkgs.nixlore.dev>
References: <605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605771#issuecomment-8086130857
X-GitHub-Login: aoqia194
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vivaldi://about currently shows the exact same command line for both the KDE and terminal runs. Since the issue seems to be resolved somehow for me, it probably won't be replicatable now.
In the env diff, the only var you listed that was in the diff was XDG_DATA_DIRS, and of course this is going to be listed because KDE has a lot of things in the env when KRunner is used.

I'm going to close this issue now since I can't replicate it, but I will open it and do more digging if it shows up again (hopefully not). Thank you for your extensive help here!
