From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Rust and cargo improvements
Date: Tue, 14 Jun 2016 21:19:39 +0000
Message-ID: <16052.c226019685@nixpkgs.nixlore.dev>
In-Reply-To: <16052@nixpkgs.nixlore.dev>
References: <16052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16052#issuecomment-226019685
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmh that is right there is no build-managers cargo anymore. have you added any custom patches to nixpkgs? I'm not having that problem... I rebased on master and added a sha256 fix for the exa package, and added a rustc alias, can you try again?
