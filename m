From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sun, 05 Apr 2020 21:28:48 +0000
Message-ID: <76420.c609487044@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-609487044
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ericdallo, you can find the "unwrapped" path just by opening the file `/nix/store/p3c9ixrpwrwnlslnlz5hz0rbjbjml1nh-flutter-stable-1.12.13+hotfix.8/bin/flutter`. The binary is just a wrapper that set some environment variables before call the real flutter binary.
Otherwise, I think you could use a nix-store command to get the dependency path. If you need it, I will give it you but I don't remember the command right now.
