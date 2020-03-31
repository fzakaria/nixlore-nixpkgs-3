From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: Document the original bundle, not the bundlerApp's:
Date: Tue, 31 Mar 2020 17:16:35 +0000
Message-ID: <83804.c606760509@nixpkgs.nixlore.dev>
In-Reply-To: <83804@nixpkgs.nixlore.dev>
References: <83804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83804#issuecomment-606760509
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wondered, too, whether we could get away with providing a completely-fake shim implementation of bundler/setup that would just pass, because we previously put everything on the GEM_PATH.

If there's ever going to be an app that some strategy like this wouldn't work on, it's going to be Shopify's core platform. Maybe I'll give this a shot there when I get a chance.
