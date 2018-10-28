From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Sun, 28 Oct 2018 01:10:24 +0000
Message-ID: <47684.c433668041@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#issuecomment-433668041
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another very important reason to have this function is to make it easy for beginners to get started with writing NixOS tests for their own projects. It's really a 'killer feature' of the Nix ecosystem so it should be easy to get started with.
Would you really want to point people at these weird, undocumented deep imports?

This function is easy to get started with and it scales well into 'serious projects' and setups with a company overlay, for example.
