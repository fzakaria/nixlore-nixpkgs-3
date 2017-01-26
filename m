From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.11 -> 1.1.15, add security patch.
Date: Thu, 26 Jan 2017 12:38:37 +0000
Message-ID: <21023.c275378969@nixpkgs.nixlore.dev>
In-Reply-To: <21023@nixpkgs.nixlore.dev>
References: <21023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21023#issuecomment-275378969
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not related to the CVE, but was added as part of upgrading to 1.1.14 as originally done in another PR: https://github.com/NixOS/nixpkgs/pull/16217/files#diff-6419c747d225d6615bb68bce4fcf42ecR23 .

Removing that flag doesn't seem to change behavior of normal build (it decides to not build any wrappers) I'll see what happens when cross-compiling.

Are you looking to enable and install the wrapper?
