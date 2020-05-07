From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Don't use the 'nix' command
Date: Thu, 07 May 2020 13:36:01 +0000
Message-ID: <87182.c625259919@nixpkgs.nixlore.dev>
In-Reply-To: <87182@nixpkgs.nixlore.dev>
References: <87182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87182#issuecomment-625259919
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look innocent so i'd have no objections merging them but i am interested in understanding how the pre-allocated queue size or the end-pattern blocked this specific test while they work on more than 200 other tests.
