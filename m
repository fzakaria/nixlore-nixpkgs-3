From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timedated can't start because of missing /etc/localtime
Date: Sat, 03 Apr 2021 13:20:06 +0000
Message-ID: <67673.c812864723@nixpkgs.nixlore.dev>
In-Reply-To: <67673@nixpkgs.nixlore.dev>
References: <67673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67673#issuecomment-812864723
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still important to me - ran into this issue I think as singularity expects /etc/localtime: https://github.com/hpcng/singularity/issues/5465
