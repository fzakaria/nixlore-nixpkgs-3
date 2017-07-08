From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta: fails to run due to missing libgtk-3.so.0
Date: Sat, 08 Jul 2017 17:31:38 +0000
Message-ID: <27241.c313869820@nixpkgs.nixlore.dev>
In-Reply-To: <27241@nixpkgs.nixlore.dev>
References: <27241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27241#issuecomment-313869820
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a bad use of `find` by me, there is a `libgtk-3.so.0` at `/nix/store/5hz1yin8axxvnwq2q4nwickszdsyjyxi-gtk+3-3.22.8/lib/libgtk-3.so.0`
