From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: use test-database in checkPhase
Date: Thu, 04 Oct 2018 17:24:57 +0000
Message-ID: <47871.c427102272@nixpkgs.nixlore.dev>
In-Reply-To: <47871@nixpkgs.nixlore.dev>
References: <47871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47871#issuecomment-427102272
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use fetchurl instead of builtins.fetchurl IIUC.
