From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iojs: Update to 1.8.1
Date: Thu, 23 Apr 2015 01:53:52 +0000
Message-ID: <7508.c95387400@nixpkgs.nixlore.dev>
In-Reply-To: <7508@nixpkgs.nixlore.dev>
References: <7508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7508#issuecomment-95387400
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was expecting that the build process wouldn't change in 12 days, and was building rustc yesterday. I'll build it in the future..

Now, I can't actually figure out where the configure flag is coming from. It's not in `/pkgs/development/web/iojs/default.nix` nor is it mentioned in the build's `env-vars` file, nor can I find any documentation about the flag being added by anything in stdenv.mkDerivation. Anybody know where that flag is coming from?

Note: In io.js 1.8.1, a `--enable-static` flag was added via [this PR](https://github.com/iojs/io.js/pull/1341).
