From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix 'nproc not found' on darwin
Date: Tue, 11 Oct 2016 12:47:50 +0000
Message-ID: <19450.c252906769@nixpkgs.nixlore.dev>
In-Reply-To: <19450@nixpkgs.nixlore.dev>
References: <19450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19450#issuecomment-252906769
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, new implementation uses sysctl call instead: https://hg.python.org/cpython/file/tip/Modules/posixmodule.c#l10944
