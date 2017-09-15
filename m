From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `mutt` causes `texlive-bin`, `systemd` (and others) to be build
Date: Fri, 15 Sep 2017 09:14:08 +0000
Message-ID: <29368.c329727446@nixpkgs.nixlore.dev>
In-Reply-To: <29368@nixpkgs.nixlore.dev>
References: <29368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29368#issuecomment-329727446
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so.  We have quite large build-time closures.  You *can* inspect `nix-store -q --graph /nix/store/fyx4fsb6lqr0w2q7nsmk4bglwar1b1r6-mutt-1.9.0.drv` if you see some really useless dependency link...
