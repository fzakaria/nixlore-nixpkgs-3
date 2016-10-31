From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Mon, 31 Oct 2016 17:51:53 +0000
Message-ID: <19940.r6488981@nixpkgs.nixlore.dev>
In-Reply-To: <19940@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#pullrequestreview-6488981
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These changes looks good, except for the removal of the `topLevelArguments` set, and the `trivialBuilders`, `stdenvDefault`, `allPackages` modifications.
