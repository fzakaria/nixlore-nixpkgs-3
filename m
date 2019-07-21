From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 fails to build with linux_latest
Date: Sun, 21 Jul 2019 11:44:31 +0000
Message-ID: <65219.c513546576@nixpkgs.nixlore.dev>
In-Reply-To: <65219@nixpkgs.nixlore.dev>
References: <65219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65219#issuecomment-513546576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Legacy kernel driver and latest kernel... is just a combination that usually won't work.  The version in nixpkgs master is the latest one [provided by upstream](https://www.nvidia.com/object/unix.html) ATM (390.116).
