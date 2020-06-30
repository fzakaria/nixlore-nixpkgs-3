From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.cohttp-async: init at 2.5.1
Date: Tue, 30 Jun 2020 09:18:56 +0000
Message-ID: <88886.r439829645@nixpkgs.nixlore.dev>
In-Reply-To: <88886@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886#pullrequestreview-439829645
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds fine for me. A bit of tidying up would be nice though:

* efa7f1dabf4fb591a3943450a4b15369fd6819b9 has a bit of a messy diff seems like some unnecessary indentation changes got commited. Also use the [nixpkgs commit message format](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes)
* split 8baf77bf2fd1a0a9c3e8b4a21fb5ab6a6ee74c7e into three commits adding the individual packages.
