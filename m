From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock-fancy crashes if busybox is installed
Date: Sat, 05 Oct 2019 17:07:27 +0000
Message-ID: <70162.c538668952@nixpkgs.nixlore.dev>
In-Reply-To: <70162@nixpkgs.nixlore.dev>
References: <70162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70162#issuecomment-538668952
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `--suffix` coreutils specific?
If not I wouldn't hardcode coreutils in but lower the priority of busybox instead.
