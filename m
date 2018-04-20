From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: async_generator is missing from our version of aiohttp
Date: Fri, 20 Apr 2018 09:21:08 +0000
Message-ID: <39185.c383038647@nixpkgs.nixlore.dev>
In-Reply-To: <39185@nixpkgs.nixlore.dev>
References: <39185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39185#issuecomment-383038647
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is a test dependency introduced in https://github.com/aio-libs/aiohttp/commit/374f173448d2a7ffc01b6c4e0c8ea65c08f49b78.
It should be added to aiohttp's `checkInputs` (the one in `pythonPackages` as this is not specific to Home Assistant).
