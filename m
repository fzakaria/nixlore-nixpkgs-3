From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Sun, 31 Jul 2016 09:30:02 +0000
Message-ID: <16752.c236420269@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-236420269
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: Thanks. One thing I'm not sure about is the package names `android-studio-openjdk` vs `android-studio-oraclejdk`. Maybe they should be `android-studio` (default to OpenJDK) and `android-studio-oraclejdk`? I also don't have a strong opinion about the path, so if you still feel `idea.android-studio` is right I'm happy to change to that too.
