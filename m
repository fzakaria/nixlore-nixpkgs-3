From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when installing bumblebee
Date: Sun, 21 Jul 2019 17:02:14 +0000
Message-ID: <30702.c513570652@nixpkgs.nixlore.dev>
In-Reply-To: <30702@nixpkgs.nixlore.dev>
References: <30702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30702#issuecomment-513570652
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I got the same error on 19.03 - I think it means that the kernel you're **currently running** does not support 32bit emulation. Try booting into the default kernel and then running rebuild from there - this worked for me.
