From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Mon, 18 May 2020 16:42:47 +0000
Message-ID: <87853.c630303805@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-630303805
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also what about the tests? The linter forces 4 spaces for some reason. Or are the contents of multiline strings not checked at all?

The test linter most likely forces 4 spaces, because it's python and follows [PEP8](https://www.python.org/dev/peps/pep-0008/#indentation).
