From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cassandra 2.0
Date: Thu, 26 Feb 2015 10:01:20 +0000
Message-ID: <6565.c76151312@nixpkgs.nixlore.dev>
In-Reply-To: <6565@nixpkgs.nixlore.dev>
References: <6565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6565#issuecomment-76151312
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman OK, no problem.
1. I thought about passing the imported file directly but decided using a version instead would give better user experience. Yes it's ugly to us developers but I think it's more intuitive, cleaner and easier for users who just want to override the package with a specific version.
2. I will open another pull request but isn't this something we want to look into? Considering Nix is actually a programming language, I think simple DRY code like this should not be an issue at all. Writing like this should solve issues like https://github.com/NixOS/nixpkgs/issues/6188 in future. It makes maintaining and upgrading packages very easy, even for new users.
