From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch*: print a trace warning about md5 deprecation
Date: Fri, 07 Oct 2016 18:28:03 +0000
Message-ID: <19334.r3354100@nixpkgs.nixlore.dev>
In-Reply-To: <19334@nixpkgs.nixlore.dev>
References: <19334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19334#pullrequestreview-3354100
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a lot of duplicated code. Is there any good way to abstract over the problem to minimize code duplication? Also I think this will be a pain with `nix-env -qa`
