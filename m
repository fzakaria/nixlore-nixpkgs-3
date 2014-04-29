From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go 1.0.3: Fix broken build due to gcc 4.8 bugs
Date: Tue, 29 Apr 2014 20:42:37 +0000
Message-ID: <2418.c41729387@nixpkgs.nixlore.dev>
In-Reply-To: <2418@nixpkgs.nixlore.dev>
References: <2418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2418#issuecomment-41729387
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... can you make a patch instead of using sed?

If we use a patch we will know when upstream updates this code; the patch will fail. With sed we don't know if/when they change the code in some way. Sed will just ignore non-matches and we may get an unexpected / non-patched result.
