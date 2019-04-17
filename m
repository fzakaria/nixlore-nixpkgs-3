From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Wed, 17 Apr 2019 16:52:53 +0000
Message-ID: <59595.c484172843@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-484172843
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes let's upstream that. Now, I might still want to ban all sorts of ambient authority at build time, be it config files or environment variables, but it just seems inconsistent on upstream's to make one only file controlled when the other isn't.
