From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: 8.5.4 -> 8.5.5
Date: Thu, 12 Sep 2019 14:39:08 +0000
Message-ID: <68547.c530856902@nixpkgs.nixlore.dev>
In-Reply-To: <68547@nixpkgs.nixlore.dev>
References: <68547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68547#issuecomment-530856902
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @joachifm! Please take another look.

> Please use 8.5.5 instead of the pre-release version.

Ok, done.

> If you make changes to the build, please also verify that runtime purity is preserved (it was a real pain to achieve so I'm wary of any changes).

I only changed the `buildCommand` since the earlier one failed to build 9.0a6. However, with 8.5.5, the current `buildCommand` works fine, so I've reverted those changes.
