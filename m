From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add section on fetching sources
Date: Wed, 29 Apr 2015 20:24:37 +0000
Message-ID: <7635.c97573951@nixpkgs.nixlore.dev>
In-Reply-To: <7635@nixpkgs.nixlore.dev>
References: <7635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7635#issuecomment-97573951
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking out loud: I never understood the need for those fetchFrom\* functions. IMHO, it is easier to use plain fetchzip, because then you can pass a single URL argument, instead of having to decompose the URL into owner, repo, rev. (I would have renamed fetchzip to fetcharchive though, since it also handles tarballs.)
