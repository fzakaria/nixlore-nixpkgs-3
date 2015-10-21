From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: remove old 1.x, make 2.x default
Date: Wed, 21 Oct 2015 15:17:58 +0000
Message-ID: <10511.c149929128@nixpkgs.nixlore.dev>
In-Reply-To: <10511@nixpkgs.nixlore.dev>
References: <10511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10511#issuecomment-149929128
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should `librecad` be a "symlink" to the `librecad2` package, so if someone installed the package "librecad" he get's an update to 2; if the package "librecad2" is installed, one get updates for that.
