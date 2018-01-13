From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilty Roundup 32
Date: Sat, 13 Jan 2018 19:17:12 +0000
Message-ID: <33826.c357459078@nixpkgs.nixlore.dev>
In-Reply-To: <33826@nixpkgs.nixlore.dev>
References: <33826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33826#issuecomment-357459078
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsndfile`: it's complicated.
`CVE-2017-14245` and `CVE-2017-14246` are https://github.com/erikd/libsndfile/issues/317 — there is an unmerged superficial fix in https://github.com/erikd/libsndfile/pull/325 with a stalled conversation, and the maintainers think about a proper fix.
