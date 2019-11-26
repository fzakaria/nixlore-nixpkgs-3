From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.papermill: init at 1.2.1
Date: Tue, 26 Nov 2019 12:13:22 +0000
Message-ID: <74208.c558602053@nixpkgs.nixlore.dev>
In-Reply-To: <74208@nixpkgs.nixlore.dev>
References: <74208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74208#issuecomment-558602053
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer while it is true that both have not been updated since January they both have their test suites fully enabled and have no external dependencies (ansiwrap depends on textwrap3, textwrap3 has no dependencies). I think these packages should be easy to maintain for this reason.
