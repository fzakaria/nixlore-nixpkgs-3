From: "demyanrogozhin" <demyanrogozhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Sat, 27 Oct 2018 22:38:12 +0000
Message-ID: <48836.c433660754@nixpkgs.nixlore.dev>
In-Reply-To: <48836@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#issuecomment-433660754
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what you can try is `enableParallelBuilding = true;`. It doesn't work with all packages, but if it does, it speeds up the build by using all available CPU cores (currently this is only built on one core).

Didn't know that, thanks for clarification @xeji. Added this tweak and enable tests.
