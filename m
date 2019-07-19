From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP python37Packages.textacy: fixing broken package
Date: Fri, 19 Jul 2019 07:17:29 +0000
Message-ID: <65022.c513121423@nixpkgs.nixlore.dev>
In-Reply-To: <65022@nixpkgs.nixlore.dev>
References: <65022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65022#issuecomment-513121423
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Thanks for the feedback.

I was poking around in the awscli package recently and noticed that it overrides some python dependencies such as [pyyaml](https://github.com/NixOS/nixpkgs/blob/483d50e2cc1e4fe6c4b997c90e1c875e237a25ae/pkgs/tools/admin/awscli/default.nix#L24) which is a couple of minor versions behind. Does anyone have any comments on whether that would be an appropriate solution in this case to pin scitkit-learn to <0.21?
