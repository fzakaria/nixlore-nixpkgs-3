From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.pandoc-include-code doesn't build due to failed tests
Date: Tue, 19 Jun 2018 16:26:00 +0000
Message-ID: <42073.c398460964@nixpkgs.nixlore.dev>
In-Reply-To: <42073@nixpkgs.nixlore.dev>
References: <42073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42073#issuecomment-398460964
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are in the `test` directory which is listed in `hs-source-dirs` for the `filter-tests` suite. Isn't that enough?
