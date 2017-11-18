From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: split out perl dependencies
Date: Sat, 18 Nov 2017 09:23:42 +0000
Message-ID: <27305.c345430002@nixpkgs.nixlore.dev>
In-Reply-To: <27305@nixpkgs.nixlore.dev>
References: <27305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27305#issuecomment-345430002
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracing the executables on the current `master`, `man` uses `preconv nroff grotty troff groff tbl` and `ronn` uses `grotty troff groff` from the groff package, all of which are in the default output.
