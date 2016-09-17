From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2 init: move /run/keys mount to boot.specialFileSystems
Date: Sat, 17 Sep 2016 11:41:42 +0000
Message-ID: <18691.r455171@nixpkgs.nixlore.dev>
In-Reply-To: <18691@nixpkgs.nixlore.dev>
References: <18691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18691#pullrequestreview-455171
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the major difference between ramfs and tmpfs is that the latter can be written to swap, right? That might be a security concern
