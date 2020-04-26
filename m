From: "tviti" <tviti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstan: Building models fills up /run/user/1000, then fails
Date: Sun, 26 Apr 2020 06:41:03 +0000
Message-ID: <85590.c619493921@nixpkgs.nixlore.dev>
In-Reply-To: <85590@nixpkgs.nixlore.dev>
References: <85590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85590#issuecomment-619493921
X-GitHub-Login: tviti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right, that at the very least this probably shouldn't be considered a nixpkgs "bug", but rather a caveat when using rstan on nixos. Will make a note of this on the stan discourse page.
