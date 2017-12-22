From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: package build troubles
Date: Fri, 22 Dec 2017 03:49:26 +0000
Message-ID: <31896.c353515923@nixpkgs.nixlore.dev>
In-Reply-To: <31896@nixpkgs.nixlore.dev>
References: <31896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31896#issuecomment-353515923
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. What I found is that `bn`'s checksum file has a `null` value for the `package` key (while other packages seem to be fine)
