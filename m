From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: remove pytest_xdist and fix the tests
Date: Tue, 13 Aug 2019 17:37:08 +0000
Message-ID: <66574.c520932845@nixpkgs.nixlore.dev>
In-Reply-To: <66574@nixpkgs.nixlore.dev>
References: <66574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66574#issuecomment-520932845
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks for letting me know. I see your PR still requires `pytest_xdist` though, I'll rebase this over it then and fix the test without it.
