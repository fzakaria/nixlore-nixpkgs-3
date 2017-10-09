From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Mon, 09 Oct 2017 16:55:07 +0000
Message-ID: <30088.c335217001@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-335217001
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I wrote an alternative version of the [`print-hashes`](https://gist.github.com/bachp/01b988711b9c32ef8db11c059a461644) script that doesn't required the date and prints an attr set that can be pasted directly into the `.nix` file. 

My plan was to submit this while adding support for aarch64, but it might be helpful here already.
