From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cmake: 3.11.2 -> 3.12.1
Date: Sat, 18 Aug 2018 17:13:06 +0000
Message-ID: <44910.c414072868@nixpkgs.nixlore.dev>
In-Reply-To: <44910@nixpkgs.nixlore.dev>
References: <44910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44910#issuecomment-414072868
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only using the vendored one when building with `useSharedLibraries = false`, which is the case for the bootstrap version in the darwin stdenv.
