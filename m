From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mailutils: 2.2 -> 3.2
Date: Sun, 23 Jul 2017 19:52:40 +0000
Message-ID: <27580.c317277485@nixpkgs.nixlore.dev>
In-Reply-To: <27580@nixpkgs.nixlore.dev>
References: <27580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27580#issuecomment-317277485
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with sandboxing.

A travis job suddenly failed with `fetchgit` hash mismatch: https://travis-ci.org/NixOS/nixpkgs/jobs/256661069 . It used to pass, and `fetchgit` arguments have not changed. I don't know how this is possible.
