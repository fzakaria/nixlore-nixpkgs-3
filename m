From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: 4.8.6 -> 5.2.0
Date: Tue, 05 Mar 2019 08:56:22 +0000
Message-ID: <56532.r210556674@nixpkgs.nixlore.dev>
In-Reply-To: <56532@nixpkgs.nixlore.dev>
References: <56532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56532#pullrequestreview-210556674
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

I'd just need to override jre to be oraclejre8 as the new O365Interactive protocol requires JavaFX support.

Reviewed-by: dguibert <dguibert@users.noreply.github.com>
