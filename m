From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: async_generator is missing from our version of aiohttp
Date: Fri, 20 Apr 2018 05:28:12 +0000
Message-ID: <39185.c382981485@nixpkgs.nixlore.dev>
In-Reply-To: <39185@nixpkgs.nixlore.dev>
References: <39185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39185#issuecomment-382981485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The version of hass on unstable doesn't pass the tests without.

Which tests do you mean? I can build Home Assistant just fine and the tests in `nixos/tests/home-assistant.nix` are also working.
Also note that there is no `async_generator` in `aiohttp` v3.1.1's `install_requires`: https://github.com/aio-libs/aiohttp/blob/v3.1.1/setup.py#L71-L74.
