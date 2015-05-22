From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update versions
Date: Fri, 22 May 2015 04:50:55 +0000
Message-ID: <7402.c104507674@nixpkgs.nixlore.dev>
In-Reply-To: <7402@nixpkgs.nixlore.dev>
References: <7402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7402#issuecomment-104507674
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, that with https://github.com/NixOS/nixpkgs/commit/efd4fcbebc09d2c40713913de40786d8cb31ed9c the `GENERATOR_FLAVOR` error goes away. Now failing for `third_party/angle` as (probably the first one of many) an instance of https://crbug.com/462153

Looking forward to your `gyp2nix` for packaging https://code.google.com/p/webrtc/ and other chromium-related stuff.
