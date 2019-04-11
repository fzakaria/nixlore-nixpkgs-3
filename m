From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk8: 1.8.0_121-8.20.0.5 -> 1.8.0_202-8.36.0.1
Date: Thu, 11 Apr 2019 16:27:23 +0000
Message-ID: <58990.c482186666@nixpkgs.nixlore.dev>
In-Reply-To: <58990@nixpkgs.nixlore.dev>
References: <58990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58990#issuecomment-482186666
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that the one being updated here is just a stop-gap until someone can figure out how to make plain vanilla openjdk build on darwin.  I haven't looked into this because I don't have a darwin system.

WRT this specific PR: we should keep `openjdk/8.nix` and `openjdk/darwin/8.nix` at the same version.
