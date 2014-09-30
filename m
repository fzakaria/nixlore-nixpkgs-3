From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustcMaster: Fix test_override_env and enable tests
Date: Tue, 30 Sep 2014 23:52:36 +0000
Message-ID: <4339.c57400763@nixpkgs.nixlore.dev>
In-Reply-To: <4339@nixpkgs.nixlore.dev>
References: <4339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4339#issuecomment-57400763
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to submit the included patch upstream.

Rust has quite an extensive test suite. I'm putting this here as a PR to get a sense of whether people agree that enabling tests is a good idea even if it means we have to disable parallel building for now (due to rust-lang/rust#16305, as mentioned before).
