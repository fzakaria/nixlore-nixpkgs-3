From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: add gcc build dep for darwin
Date: Wed, 30 Mar 2016 07:00:49 +0000
Message-ID: <14204.c203280532@nixpkgs.nixlore.dev>
In-Reply-To: <14204@nixpkgs.nixlore.dev>
References: <14204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14204#issuecomment-203280532
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benmont Could we maybe only add the gcc dependency if we're on darwin? For instance, if we ever decide to make clang the default compiler this might break the build. Or does cmus doesn't work with clang, which iirc is the default on darwin?
