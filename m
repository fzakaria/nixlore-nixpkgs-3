From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.cryptography{,_vectors}: 2.3.1 -> 2.4.2
Date: Fri, 18 Jan 2019 22:57:34 +0000
Message-ID: <53963.c455714862@nixpkgs.nixlore.dev>
In-Reply-To: <53963@nixpkgs.nixlore.dev>
References: <53963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53963#issuecomment-455714862
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fine. All package tests still pass (a few are being skipped), I ran a few additional tests without any problems, and performed many Python rebuilds to check if some packages depend on version `2.3.1` or `2.3.x`. I did not find any errors related to this PR during testing.
