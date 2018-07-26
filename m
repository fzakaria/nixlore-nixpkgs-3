From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMaven: Check for authenticated attribute
Date: Thu, 26 Jul 2018 01:19:22 +0000
Message-ID: <44091.c407945464@nixpkgs.nixlore.dev>
In-Reply-To: <44091@nixpkgs.nixlore.dev>
References: <44091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44091#issuecomment-407945464
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure I follow ... `authenticated` is _written out_ by `mvn2nix`, right?  Do you mean that `buildMaven` doesn't know what repo the dep belongs to?
