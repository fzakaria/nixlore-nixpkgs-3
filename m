From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove perl dependency in activation scripts
Date: Fri, 01 Jan 2021 16:40:26 +0000
Message-ID: <51198.c753341806@nixpkgs.nixlore.dev>
In-Reply-To: <51198@nixpkgs.nixlore.dev>
References: <51198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51198#issuecomment-753341806
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt at rewriting `setup-etc.pl` in rust [here](https://gitlab.com/xaverdh/nixpkgs-rust/-/blob/master/setup-etc/src/main.rs). This is also my first program in rust *ever*, so please don't blindly run this on your system as root (just yet).
suggestions / help / reviews are welcome!
