From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpm: fix vulnerable dependency (for 16.09)
Date: Wed, 08 Feb 2017 05:24:39 +0000
Message-ID: <22511.c278232558@nixpkgs.nixlore.dev>
In-Reply-To: <22511@nixpkgs.nixlore.dev>
References: <22511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22511#issuecomment-278232558
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not a cherry-pick, no, that's why I opened a separate PR with a different commit. The difference is a warning by bundler, but no errors as such.
