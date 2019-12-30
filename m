From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Mon, 30 Dec 2019 01:01:26 +0000
Message-ID: <76673.c569558394@nixpkgs.nixlore.dev>
In-Reply-To: <76673@nixpkgs.nixlore.dev>
References: <76673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76673#issuecomment-569558394
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I clearly remember testing it after seeing the nix code behind `buildRustPackage` not mentioning `dontCheck` but `doCheck` instead, but I might have made a mistake in that test. I am trying to reproduce it now (unfortunately building it takes forever), but it was probably a mistake while testing.
Edit: Cannot reproduce it, so it indeed seems to have been a mistake in my test at the time.
