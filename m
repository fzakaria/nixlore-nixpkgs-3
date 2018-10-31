From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl added info manual, tested on nixos x86_64
Date: Wed, 31 Oct 2018 22:00:26 +0000
Message-ID: <49555.c434862880@nixpkgs.nixlore.dev>
In-Reply-To: <49555@nixpkgs.nixlore.dev>
References: <49555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49555#issuecomment-434862880
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael Raskin <notifications@github.com> writes:
> Don't we need to install the manual, not just build it?

$ find result/ -type f | grep info
result/share/info/asdf.info
result/share/info/sbcl.info-2
result/share/info/sbcl.info
result/share/info/sbcl.info-1
result/share/info/dir

is that not enough?  how would i "install the manual"?
