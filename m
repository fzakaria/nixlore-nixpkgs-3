From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support ld-wrapper.sh uses wrong readlink on darwin
Date: Sat, 27 Feb 2016 11:05:29 +0000
Message-ID: <13492.c189618646@nixpkgs.nixlore.dev>
In-Reply-To: <13492@nixpkgs.nixlore.dev>
References: <13492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13492#issuecomment-189618646
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because it was a mass rebuild, so it went through the staging branch. There are lots of hurdles delaying changes from getting to channels. (EDITed grammar)
