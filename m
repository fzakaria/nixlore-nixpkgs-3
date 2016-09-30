From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Fri, 30 Sep 2016 11:08:43 +0000
Message-ID: <19054.c250718764@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250718764
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree @dezgeg, @obadz -- I don't think this is the right solution. I'm beginning to think the right solution is to have a release note -- there are a lot of WMs to fix: https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/x11/window-managers and I don't think this just impacts i3.
