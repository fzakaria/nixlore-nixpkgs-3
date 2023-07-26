From: "smravec" <smravec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Wed, 26 Jul 2023 11:39:19 +0000
Message-ID: <32555.c1651636475@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-1651636475
X-GitHub-Login: smravec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think you can start plymouth before the stage 1 but you could instead of having them displayed redirect their output to some log file (which you could look at later in chroot if your system is not booting)
