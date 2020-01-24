From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Do not allow missing kernel modules in initrd
Date: Fri, 24 Jan 2020 23:14:52 +0000
Message-ID: <78430.c578338856@nixpkgs.nixlore.dev>
In-Reply-To: <78430@nixpkgs.nixlore.dev>
References: <78430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-578338856
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting `allowMissing` actually work for you?
I guess it shouldn't due to https://github.com/NixOS/nixpkgs/pull/69511
