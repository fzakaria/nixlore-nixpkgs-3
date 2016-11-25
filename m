From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix crash at startup with open source radeon drivers
Date: Fri, 25 Nov 2016 22:27:12 +0000
Message-ID: <20269.c263028493@nixpkgs.nixlore.dev>
In-Reply-To: <20269@nixpkgs.nixlore.dev>
References: <20269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20269#issuecomment-263028493
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Could you open an issue for this and tag me on it?

It looks like ubuntu has a version-script.patch for openssl which adds these version symbols.

I can try to build openssl-steam with that patch, but I might need your help to test it.
