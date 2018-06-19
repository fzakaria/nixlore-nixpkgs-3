From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: Limit usage of --extra-framework-dirs on Darwin for compat
Date: Tue, 19 Jun 2018 16:19:53 +0000
Message-ID: <41084.c398459110@nixpkgs.nixlore.dev>
In-Reply-To: <41084@nixpkgs.nixlore.dev>
References: <41084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41084#issuecomment-398459110
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not `hostPlatform.isDarwin && versionAtLeast nativeGhc.version "8.0"` then?
