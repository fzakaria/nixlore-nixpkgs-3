From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 19:05:51 +0000
Message-ID: <53300.c451682302@nixpkgs.nixlore.dev>
In-Reply-To: <53300@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#issuecomment-451682302
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented all of your feedback.

The `packages.nix` file has been renamed to `default.nix`, explaining that it defines all OpenRA packages, and I have added a bit of an overview to it.

I have added `recurseIntoAttrs` to the `buildOpenRASet` function, so both the engine and mod sets will have them set.
