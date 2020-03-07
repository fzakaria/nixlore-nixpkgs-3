From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: add wrapper to set GERBIL_HOME
Date: Sat, 07 Mar 2020 02:39:19 +0000
Message-ID: <81901.c596036780@nixpkgs.nixlore.dev>
In-Reply-To: <81901@nixpkgs.nixlore.dev>
References: <81901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81901#issuecomment-596036780
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good or a bad reason this hasn't been solved by my previous commit, and/or why the same technique cannot be used? I thought I had patched all occurrences of `(getenv "GERBIL_HOME" ...)` — if somehow I failed, this ought to be fixed.
