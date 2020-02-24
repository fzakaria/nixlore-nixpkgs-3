From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 2.0.0 -> 2.1.0
Date: Mon, 24 Feb 2020 12:54:58 +0000
Message-ID: <80739.c590305500@nixpkgs.nixlore.dev>
In-Reply-To: <80739@nixpkgs.nixlore.dev>
References: <80739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80739#issuecomment-590305500
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't just update this version. Does 2.0 remain compatible with 2.1 in all cases? If not we should consider having another attribute within nixpkgs. The update to Bazel 2.0 already caused some breakage that we didn't get rid of yet. See the relevant conversations in https://github.com/NixOS/nixpkgs/pull/76851 and my WIP PR #80953.
