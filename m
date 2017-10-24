From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Package some security/pentesting tools
Date: Tue, 24 Oct 2017 15:11:17 +0000
Message-ID: <30542.c339024230@nixpkgs.nixlore.dev>
In-Reply-To: <30542@nixpkgs.nixlore.dev>
References: <30542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30542#issuecomment-339024230
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nitpick alert - dnsenum and fierce do not run the preInstall/postInstall hooks. Otherwise looks good.
