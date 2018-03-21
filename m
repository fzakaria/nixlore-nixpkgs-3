From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update fontconfig and freetype
Date: Wed, 21 Mar 2018 08:00:17 +0000
Message-ID: <36371.c374858291@nixpkgs.nixlore.dev>
In-Reply-To: <36371@nixpkgs.nixlore.dev>
References: <36371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36371#issuecomment-374858291
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping versions in this files will not ever lead to any desirable consequences (the makefile references exact tarball names, for example).

Switching to `--with-system-freetype` (maybe also for `fontconfig`) might be or not be a good idea, needs testing.
