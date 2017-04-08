From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Sat, 08 Apr 2017 15:37:41 +0000
Message-ID: <24708.c292725683@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292725683
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

«I also don't think that the community at large is building gcc all day long;» — I don't think we have that many issues that touch the entire community at large.

« If someone were to get at the same level of knowledge as you are on this issue, this person would first need to build the projects you are talking about and find what is actually overlapping. » — people tagged, and people with less but still significant experience in the question, have read enough logs of gcc builds to know that bootstrap does overlap and this overlap is annoying…
