From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cherry-pick ghcjsHEAD upgrade on release-17.09
Date: Mon, 23 Oct 2017 14:34:47 +0000
Message-ID: <30711.c338679373@nixpkgs.nixlore.dev>
In-Reply-To: <30711@nixpkgs.nixlore.dev>
References: <30711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30711#issuecomment-338679373
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info @cocreature, Apparently I missed your [patch](https://github.com/NixOS/nixpkgs/commit/d5a33e8f386addaa328bdb353e524bfd80f99537) in my previous cherry-pick.

In https://github.com/NixOS/nixpkgs/compare/release-17.09...LumiGuide:release-17.09-ghcjsHEAD-shims-upgrade I cherry-picked your patch on top of release-17.09. I'm currently testing if that resolves the problem. I will create a PR if it does.
