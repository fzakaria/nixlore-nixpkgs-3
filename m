From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsies: 2026.10.14 -> 2026.11.30
Date: Wed, 30 Dec 2026 14:46:26 +0000
Message-ID: <600663.c8224531713@nixpkgs.nixlore.dev>
In-Reply-To: <600663@nixpkgs.nixlore.dev>
References: <600663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600663#issuecomment-8224531713
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Never seen a solution for it though!

There’s an option to install Nix to a case-sensitive store. It’s not the default. We’d have to make it the default and then figure out a migration story from case-insensitive to case-sensitive stores.
