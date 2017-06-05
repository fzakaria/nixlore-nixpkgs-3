From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Mon, 05 Jun 2017 17:18:21 +0000
Message-ID: <26337.c306248356@nixpkgs.nixlore.dev>
In-Reply-To: <26337@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#issuecomment-306248356
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I was wondering if I might need to set the classpath as was done [here](https://github.com/NixOS/nixpkgs/blob/cf7a383b610e182af921188e5b67e45293d25c29/pkgs/development/tools/build-managers/gradle/default.nix#L17), but I wasn't sure what to set it to. Do you think that might be it? I don't know much about java, but it seems to be having trouble launching iKVM.jar.
