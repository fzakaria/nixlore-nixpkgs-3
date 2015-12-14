From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra OOM NixOS test failures
Date: Mon, 14 Dec 2015 16:21:16 +0000
Message-ID: <10828.c164483004@nixpkgs.nixlore.dev>
In-Reply-To: <10828@nixpkgs.nixlore.dev>
References: <10828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10828#issuecomment-164483004
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: So any objections against reverting 02b568414d509b5d06dbd95bcc0868d487ed359e, removing `msize` and setting `cache=none`?
