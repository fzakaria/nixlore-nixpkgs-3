From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Mon, 12 Sep 2022 15:59:31 +0000
Message-ID: <66406.c1243951715@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-1243951715
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 what would be a way to fix it ? PR and fixing [https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L465](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L465) ? Could you open a PR for this issue ? Or should I give a try at fixing it ? Just changing `ID_FS_TYPE` from `swsuspend` to `swap` or adding an `or` clause ?
