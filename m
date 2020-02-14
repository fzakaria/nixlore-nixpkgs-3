From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] corrected postgresql support for gdal 3.0+
Date: Fri, 14 Feb 2020 21:29:57 +0000
Message-ID: <80127.r359225776@nixpkgs.nixlore.dev>
In-Reply-To: <80127@nixpkgs.nixlore.dev>
References: <80127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80127#pullrequestreview-359225776
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also rebase the pull request such that it forms clearly labelled atomic commits? For example:
- gdal: Clean up formatting
- gdal: Fix finding postgresql after 3.0 update
- gdal: Port to Python 3
