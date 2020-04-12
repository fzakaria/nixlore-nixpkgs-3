From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] stdenv: support __structuredAttrs, opt-in per package
Date: Sun, 12 Apr 2020 14:01:16 +0000
Message-ID: <85042.c612619308@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042#issuecomment-612619308
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a means to help the migration go faster. 

alternatively forcing the use of structuredAttrs can be a good way to incite people polish the code (assuming the first merge deals with most of the issues).  This may be an unpopular (or misinformed) opinion but I would be fine freezing unstable for a ~ month  while solving most issues. 
If done early enough (with some notice for people to postpone new PRs etc), we could avoid the qt  situation.
