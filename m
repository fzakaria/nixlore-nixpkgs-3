From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: Update to 1.9pre4100_4bbcfaf
Date: Thu, 23 Apr 2015 15:31:26 +0000
Message-ID: <7522.c95626189@nixpkgs.nixlore.dev>
In-Reply-To: <7522@nixpkgs.nixlore.dev>
References: <7522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7522#issuecomment-95626189
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that when you update the unstable version to a new tarball on Hydra, you must mark the build as "keep", otherwise it will be garbage-collected eventually. I've done that now.
