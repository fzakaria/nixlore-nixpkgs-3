From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Mon, 16 Nov 2015 16:52:05 +0000
Message-ID: <10306.c157095155@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-157095155
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: What I meant is the **wrapper** you're talking about is actually named `thunar` and the
actual thunar package (**wrapped**) is named `thunar-build` and aliased `thunarx-2-dev`.

As I really do not care about whether it should be the **wrapper** that gets the name of the
package or the **wrapped**, what is your actual suggestion? I took inspiration from
the clementine package where the **wrapper** got the _clementine_ name and the
**wrapped** got a _clementine-free_ name.
