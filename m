From: "plredmond" <plredmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics module: remove
Date: Fri, 10 Jul 2020 01:02:30 +0000
Message-ID: <33915.c656423978@nixpkgs.nixlore.dev>
In-Reply-To: <33915@nixpkgs.nixlore.dev>
References: <33915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33915#issuecomment-656423978
X-GitHub-Login: plredmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this hardware (MacBookPro11,5). @sondr3 did you rename and add this back to nixpkgs? I don't see it anywhere on master.

I'm making some changes to make this machine draw less power, which I may eventually PR back to nixpkgs: https://github.com/NixOS/nixpkgs/compare/nixos-20.03...plredmond:add/apple_set_os. I've tested the module which was removed in this PR and it works great; it reduces power consumption by about 30%.
