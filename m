From: "Yury-Zakharov" <Yury-Zakharov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Download_of_=E2=80=98https://nixos.org/channels/nixpkgs/nix?= =?utf-8?q?exprs.tar.bz2=E2=80=99_failed?=
Date: Wed, 01 Mar 2017 13:13:30 +0000
Message-ID: <23307.c283336082@nixpkgs.nixlore.dev>
In-Reply-To: <23307@nixpkgs.nixlore.dev>
References: <23307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23307#issuecomment-283336082
X-GitHub-Login: Yury-Zakharov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcunat
Thanks for reply
I've tried both 16.09 and unstable, result is the same.
One strange thing I've noticed is that the file my system tries to download is nixexprs.tar.bz2 while all channels (https://nixos.org/channels/) contain nixexprs.tar.xz. The same name, different extension.

Wrt the system shutdown while upgrading - I can't see neither but I just describing the behavior. Every time I issue **nixos-rebuild switch --upgrade** command, system shuts down after a while. Not restarts, not asking for something, just shuts down switching the power of a laptop off.
