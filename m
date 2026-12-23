From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich-kiosk: 0.44.2 -> 0.48.1
Date: Wed, 23 Dec 2026 23:47:06 +0000
Message-ID: <606694.c8013458162@nixpkgs.nixlore.dev>
In-Reply-To: <606694@nixpkgs.nixlore.dev>
References: <606694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606694#issuecomment-8013458162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223234706.z8VBjnHtR7az17voUS4WVEsqPqfFQ8ddsqpjKAN-jPA@z>

It would be nice to add `passthru.tests = { inherit (nixosTests) immich-kiosk; };`.
