From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbitmq is broken on release-18.03
Date: Sat, 24 Mar 2018 13:30:33 +0000
Message-ID: <37638.c375889530@nixpkgs.nixlore.dev>
In-Reply-To: <37638@nixpkgs.nixlore.dev>
References: <37638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37638#issuecomment-375889530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it locally on some 18.03 commits, but not after systemd update 2d2ab94c (!).  Picking 3e61f3b on top of 2d2ab94c^ didn't fix the build locally.
