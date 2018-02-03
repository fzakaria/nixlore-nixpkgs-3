From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 20:17:55 +0000
Message-ID: <34387.c362850929@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362850929
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c poking few files with `stat` in `/tmp` and `/nix/store` shows the timestamps with nanosecond precision.

@timokau unfortunately I didn't keep that log but yes - it failed on processing `cascmd_en.tex` complaining about `xcolor`. Ever since I haven't been able to get to that point in the build again but will post a full log if that occurs again. And the system language is set to `en_GB`.

And I'm also unsure what else to try  / test at this point :-(.
