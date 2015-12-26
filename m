From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sat, 26 Dec 2015 16:27:53 +0000
Message-ID: <11798.c167341983@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167341983
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar enough with the bring-up of the whole environment to make architectural changes. I had hoped that the `nativeTools` flag would sufficiently twiddle the configuration between bootstrapping and final builds to avoid issues like this. It seems like adding a `ccInteractive` would be a fairly intrusive change if it would be necessary to refer to it when building the stdenv.
