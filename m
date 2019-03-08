From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers: reload fails with user namespace enabled
Date: Fri, 08 Mar 2019 22:41:30 +0000
Message-ID: <57087.c471101331@nixpkgs.nixlore.dev>
In-Reply-To: <57087@nixpkgs.nixlore.dev>
References: <57087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57087#issuecomment-471101331
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that systemd-nspawn `--bind` option doesn't work well together with `-U` [[1]](https://www.freedesktop.org/software/systemd/man/systemd-nspawn.html#--bind=), does it mean that nixos containers can't be unprivileged?
