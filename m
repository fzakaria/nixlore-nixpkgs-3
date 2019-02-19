From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Tue, 19 Feb 2019 21:51:36 +0000
Message-ID: <53878.c465325537@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-465325537
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packaging seems nice. The script logic: so, a version bump requires additionally breaking the hash for prefetching to work? (for example, for fetchFromGitHub)?
