From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli version 0.10.5 not able to deploy NixOS on Azure.
Date: Sat, 28 Apr 2018 05:55:12 +0000
Message-ID: <19303.c385143402@nixpkgs.nixlore.dev>
In-Reply-To: <19303@nixpkgs.nixlore.dev>
References: <19303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19303#issuecomment-385143402
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, we should drop azure-xplat-cli (nodejs) entirely in favor of azure-cli 2.0 (python). Issue for azure-cli 2.0: https://github.com/NixOS/nixpkgs/issues/39638
