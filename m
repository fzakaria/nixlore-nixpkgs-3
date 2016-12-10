From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cjdns can't create keys in /etc
Date: Sat, 10 Dec 2016 09:50:52 +0000
Message-ID: <21038.c266194222@nixpkgs.nixlore.dev>
In-Reply-To: <21038@nixpkgs.nixlore.dev>
References: <21038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21038#issuecomment-266194222
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "hardening" is too zealous, it needs to let `preStart` run as root (or not run with `ProtectSystem = full` or whatever)
