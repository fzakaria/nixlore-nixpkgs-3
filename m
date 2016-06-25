From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 2.1.4 -> 3.0.2 and refactoring
Date: Sat, 25 Jun 2016 19:13:12 +0000
Message-ID: <16459.c228565749@nixpkgs.nixlore.dev>
In-Reply-To: <16459@nixpkgs.nixlore.dev>
References: <16459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16459#issuecomment-228565749
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just refactored the xcode package to use an already installed xcode version (so no need to download a dmg file anymore). This package also provides the xcodebuild binary (just like the xcodewrapper does).

It's a bit hacky but might be useful: https://github.com/mpscholten/nixpkgs/commit/08d61d8b5c9a48524793dffb00cffc75e9d17bbc :)
