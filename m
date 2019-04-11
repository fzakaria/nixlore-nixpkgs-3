From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs.biber on Darwin
Date: Thu, 11 Apr 2019 07:55:58 +0000
Message-ID: <35477.c482008993@nixpkgs.nixlore.dev>
In-Reply-To: <35477@nixpkgs.nixlore.dev>
References: <35477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35477#issuecomment-482008993
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this PR but only enabled the fix for `biber` for now. Enabling it for all packages would certainly result in some breakage, as suggested by @volth here:
https://github.com/NixOS/nixpkgs/pull/58158#issuecomment-475847504
