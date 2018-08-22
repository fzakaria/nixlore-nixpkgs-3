From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: fix fmtutil invocation, generate all formats
Date: Wed, 22 Aug 2018 15:23:32 +0000
Message-ID: <45466.c415071942@nixpkgs.nixlore.dev>
In-Reply-To: <45466@nixpkgs.nixlore.dev>
References: <45466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45466#issuecomment-415071942
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, a lot more rebuilds than I thought (because this should just affect the `texlive.combined` packages).
I'm afraid this will have to go through another staging iteration to fix texlive 2017.
@vcunat not sure this is worth it because we will bump to texlive 2018 shortly after, which will again go through staging.
