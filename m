From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: support for native messaging hosts in wrapper
Date: Tue, 14 Nov 2017 20:54:05 +0000
Message-ID: <31572.c344394992@nixpkgs.nixlore.dev>
In-Reply-To: <31572@nixpkgs.nixlore.dev>
References: <31572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31572#issuecomment-344394992
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice.

I will prepare cleaner version of the patch for firefox. Instead of overriding system dir, it will extend search path for native mess. hosts as `MOZ_PLUGIN_PATH` for plugins. It should have higher chance to get merged into the upstream. And if not, I have working proof of concept patching `omni.ja` in the firefox wrapper only.
