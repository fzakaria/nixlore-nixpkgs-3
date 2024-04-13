From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcec fails to communicate via HDMI-CEC on Raspberry Pi 3B
Date: Sat, 13 Apr 2024 12:51:32 +0000
Message-ID: <88299.c2053638243@nixpkgs.nixlore.dev>
In-Reply-To: <88299@nixpkgs.nixlore.dev>
References: <88299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88299#issuecomment-2053638243
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has changed, as seen [here](https://github.com/NixOS/nixpkgs/blob/1042fd8b148a9105f3c0aca3a6177fd1d9360ba5/pkgs/development/libraries/libcec/default.nix#L8C3-L8C21)

now you should use `libcec.override { withLibraspberrypi = true; }`

please ping back so we know if the issue is resolved or not
