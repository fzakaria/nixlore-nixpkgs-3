From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_linux-hardkernel:_4.14.47-139_->_4.14.55-146._A?= =?utf-8?q?dditionally,_use_vendo=E2=80=A6?=
Date: Fri, 20 Jul 2018 15:27:33 +0000
Message-ID: <43637.c406635428@nixpkgs.nixlore.dev>
In-Reply-To: <43637@nixpkgs.nixlore.dev>
References: <43637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43637#issuecomment-406635428
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't hurt! I have been guessing they would say they don't have the resources to chase this, since it clearly works for them and the failure is somewhat NixOS-specific. 

[This page](https://community.arm.com/graphics/f/discussions/2256/39-gator-driver-39-complie-error-when-enabling-the-gpu-profiling-option) implies to me that it's really a problem with the makefile in the upstream kernel. Another page I found (but can't find again) suggested it only goes wrong when you set source and destination directories for the kernel build as different, which does sound like something NixOS would do.

Maybe Hardkernel would be interested in escalating... I'll file a bug with them, maybe later today, if you don't get to it first :)
