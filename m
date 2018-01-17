From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2.7: Return full path from find_library
Date: Wed, 17 Jan 2018 09:10:17 +0000
Message-ID: <33972.c358241991@nixpkgs.nixlore.dev>
In-Reply-To: <33972@nixpkgs.nixlore.dev>
References: <33972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33972#issuecomment-358241991
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should go through the patches and see where they can be merged. This file is touched in several patches. Furthermore, whether we get an absolute path back or not does not matter; occurrences of `find_library` should be patched with a hardcoded path to the library, because that is needed for during runtime.
