From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fetchFromGitHub support submodules
Date: Fri, 18 Nov 2016 17:36:24 +0000
Message-ID: <15559.c261592513@nixpkgs.nixlore.dev>
In-Reply-To: <15559@nixpkgs.nixlore.dev>
References: <15559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15559#issuecomment-261592513
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current fix uses `fetchgit` as Fallback, ideally we’d like to have a recursive `fetchtar/fetchzip`.
