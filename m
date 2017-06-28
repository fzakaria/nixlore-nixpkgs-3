From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: use older version of apply-refact with ghc-8.0.x
Date: Wed, 28 Jun 2017 22:38:53 +0000
Message-ID: <26896.c311811927@nixpkgs.nixlore.dev>
In-Reply-To: <26896@nixpkgs.nixlore.dev>
References: <26896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26896#issuecomment-311811927
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti One could modify the script generating the auto-generated file to include a comment `# this is an auto-generated file by <name of script> do not modify` on every line.  If we would standardize on the specific string being used, we could even automatically reject PRs containing such modifications.

(Clearly, it wasn't clear enough, because the universe just created a person who didn't follow your scheme.)
