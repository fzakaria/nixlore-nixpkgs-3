From: "nrolland" <nrolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building gfortran fails on darwin
Date: Sun, 26 Apr 2015 09:40:25 +0000
Message-ID: <7261.c96354127@nixpkgs.nixlore.dev>
In-Reply-To: <7261@nixpkgs.nixlore.dev>
References: <7261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7261#issuecomment-96354127
X-GitHub-Login: nrolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stung by that guy. actually even PD has the problem of shake not compiling on Darwin as it requires gcc in its tests. https://github.com/NixOS/nixpkgs/pull/7391
