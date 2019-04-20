From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] phpPackages: update php packages
Date: Sat, 20 Apr 2019 12:20:56 +0000
Message-ID: <59904.r228876415@nixpkgs.nixlore.dev>
In-Reply-To: <59904@nixpkgs.nixlore.dev>
References: <59904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59904#pullrequestreview-228876415
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It would be nice if the git history could be cleaned up a bit. For example the first 9 commits are incorrect in that they set `pname = "name-${version}";` which I don't think would actually build. Bonus points for any other changes which would make this more readable.
