From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add .gitattributes file
Date: Sat, 24 Feb 2018 03:33:51 +0000
Message-ID: <35427.c368195986@nixpkgs.nixlore.dev>
In-Reply-To: <35427@nixpkgs.nixlore.dev>
References: <35427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35427#issuecomment-368195986
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another attribute Git supports is "merge". We may want to set "merge=union" for pkgs/top-level/all-packages.nix to make merge conflict handling a little smarter when there are two versions of the file.
