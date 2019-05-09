From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv, cacert: $NIX_SSL_CERT_FILE changes
Date: Thu, 09 May 2019 22:59:39 +0000
Message-ID: <61179.c491096905@nixpkgs.nixlore.dev>
In-Reply-To: <61179@nixpkgs.nixlore.dev>
References: <61179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61179#issuecomment-491096905
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reasoning back when I added it was to go trough the upstream codepath instead of our patches by default. But that doesn't really make sense since we want NIX_SSL_CERT_FILE to work for everything.
