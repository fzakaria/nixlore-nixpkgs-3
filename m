From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: 2.6.3 -> 3.9.1
Date: Sun, 01 Oct 2017 10:03:49 +0000
Message-ID: <29404.c333366218@nixpkgs.nixlore.dev>
In-Reply-To: <29404@nixpkgs.nixlore.dev>
References: <29404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29404#issuecomment-333366218
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sauyon `faulthandler` should be disabled for python3, otherwise `python36Packages.faulthandler` is reachable and fails to build with `ERROR: faulthandler is a builtin module since Python 3.3`.
