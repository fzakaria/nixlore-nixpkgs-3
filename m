From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: fix library path
Date: Fri, 30 Dec 2016 22:24:13 +0000
Message-ID: <21514.c269829438@nixpkgs.nixlore.dev>
In-Reply-To: <21514@nixpkgs.nixlore.dev>
References: <21514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21514#issuecomment-269829438
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Should be -- it would link the library to all the produced binaries, so `dlopen` finds them without any other measures.
