From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Darwin staging branch
Date: Wed, 09 Jan 2019 22:50:51 +0000
Message-ID: <53230.rc246576630@nixpkgs.nixlore.dev>
In-Reply-To: <53230.rc246127869@nixpkgs.nixlore.dev>
References: <53230@nixpkgs.nixlore.dev> <53230.rc246127869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53230#discussion_r246576630
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -82,9 +82,7 @@ with frameworks; with libs; {
>    PCSC                    = [ CoreData ];
>    PreferencePanes         = [];
>    PubSub                  = [];
> -  QTKit                   = [ CoreMediaIO CoreMedia MediaToolbox QuickTime VideoToolbox ];

Ah indeed, the QuickTime headers are no longer there.
