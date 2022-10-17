From: "akshaymankar" <akshaymankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2nix: disallow substitutes
Date: Mon, 17 Oct 2022 08:59:15 +0000
Message-ID: <49829.c1280519893@nixpkgs.nixlore.dev>
In-Reply-To: <49829@nixpkgs.nixlore.dev>
References: <49829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49829#issuecomment-1280519893
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to override this change easily?
Context: My team has a fairly big project and we a few forked dependencies and a few pinned dependencies. In all running `callCabal2nix` over and over again on them takes about 3 minutes in our CI. These would almost always be a cache hit for us.
