From: "greyxp1" <greyxp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vellum
Date: Sun, 27 Dec 2026 19:05:24 +0000
Message-ID: <608153.c8128146012@nixpkgs.nixlore.dev>
In-Reply-To: <608153@nixpkgs.nixlore.dev>
References: <608153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608153#issuecomment-8128146012
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo changed its build directory layout so the 1.0.0 package can't find its completions. #597599 fixes this and just needs a committer to merge it
