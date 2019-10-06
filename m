From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reliable epson
Date: Sun, 06 Oct 2019 13:27:42 +0000
Message-ID: <70491.c538747301@nixpkgs.nixlore.dev>
In-Reply-To: <70491@nixpkgs.nixlore.dev>
References: <70491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70491#issuecomment-538747301
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use https for all webarchive urls?

In *epson-escpr2* you specifiy no protocol at all (`url = [ … "web.archive.org/…" ]`), in *epson-escpr* you use https while in ￼*epson-workforce-635-nx625-series* it is only http.
