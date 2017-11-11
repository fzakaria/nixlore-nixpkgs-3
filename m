From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: language-c: add hack to deal with _Float128 in glibc
Date: Sat, 11 Nov 2017 09:08:53 +0000
Message-ID: <31498.r75927528@nixpkgs.nixlore.dev>
In-Reply-To: <31498@nixpkgs.nixlore.dev>
References: <31498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31498#pullrequestreview-75927528
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why do we have to replace the release version of `language-c` for the  entire package set? Wouldn't it suffice to build `c2hs` with the latest git version?
