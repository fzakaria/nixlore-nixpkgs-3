From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: 9fed420 -> 233543d
Date: Sat, 30 Apr 2016 21:14:00 +0000
Message-ID: <15122.c215995875@nixpkgs.nixlore.dev>
In-Reply-To: <15122@nixpkgs.nixlore.dev>
References: <15122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15122#issuecomment-215995875
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the version number. I believe fetchgit is used because the build relies on submodules, which github tarballs don't include.
