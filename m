From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 7.3 -> 7.4
Date: Mon, 31 Dec 2018 12:42:21 +0000
Message-ID: <53057.c450641750@nixpkgs.nixlore.dev>
In-Reply-To: <53057@nixpkgs.nixlore.dev>
References: <53057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53057#issuecomment-450641750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant the latter (in your parentheses).  The same change didn't cause the segfault when picked to 18.09.  I haven't tried other experiments around it.

Anyway, by default I'd trust that gcc minor updates fix more issues than they introduce.
