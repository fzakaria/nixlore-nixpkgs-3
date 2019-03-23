From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websocat: Fix on macOS
Date: Sat, 23 Mar 2019 05:04:44 +0000
Message-ID: <57895.c475839920@nixpkgs.nixlore.dev>
In-Reply-To: <57895@nixpkgs.nixlore.dev>
References: <57895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57895#issuecomment-475839920
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test failures from ofborg look legitimate -- notably, we'll have to skip the tests on macOS it seems like due to `EPERM` errors...

Does ofborg do something other than run nix-build -A websocat? As that worked for me on this commit.
