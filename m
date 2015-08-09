From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2014 -> 2015
Date: Sun, 09 Aug 2015 10:46:19 +0000
Message-ID: <8510.c129165062@nixpkgs.nixlore.dev>
In-Reply-To: <8510@nixpkgs.nixlore.dev>
References: <8510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8510#issuecomment-129165062
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley I tried to make the TexLive dependency optional, but it still defines TexLive as a dependency even if the default for TexLive support is false. Can you help me, I'm stuck on this.
