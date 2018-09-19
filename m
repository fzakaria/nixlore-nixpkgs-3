From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-crossref: refactor disable tests for 0.3.2.1
Date: Wed, 19 Sep 2018 15:22:45 +0000
Message-ID: <46893.r156879118@nixpkgs.nixlore.dev>
In-Reply-To: <46893@nixpkgs.nixlore.dev>
References: <46893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46893#pullrequestreview-156879118
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please move these changes to configuration-common.nix. I don't think the test failures are specific to Nix?
