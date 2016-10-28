From: "yotann" <yotann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable PaX mprotect() hardening
Date: Fri, 28 Oct 2016 19:30:12 +0000
Message-ID: <19951.c257008049@nixpkgs.nixlore.dev>
In-Reply-To: <19951@nixpkgs.nixlore.dev>
References: <19951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19951#issuecomment-257008049
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it's needed just to run `node -e 2+2`.
