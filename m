From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP extend gitolite module to allow declarative configuration.
Date: Sun, 31 May 2015 16:26:17 +0000
Message-ID: <7949.c107217429@nixpkgs.nixlore.dev>
In-Reply-To: <7949@nixpkgs.nixlore.dev>
References: <7949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7949#issuecomment-107217429
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: What will happen if you remove a repo from your `configuration.nix` - will it be removed? If yes, there should be a way to prevent this from happening, as this _could_ cause **data loss** in a really bad way!
