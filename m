From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, nss: enable SSLKEYLOGFILE option
Date: Thu, 11 Oct 2018 17:04:51 +0000
Message-ID: <48204.c429037660@nixpkgs.nixlore.dev>
In-Reply-To: <48204@nixpkgs.nixlore.dev>
References: <48204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48204#issuecomment-429037660
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not rebuilding firefox

Can't you just put it into `LD_LIBRARY_PATH` or something?

Btw, MITMproxy works for all SSL things, not just for NSS.
