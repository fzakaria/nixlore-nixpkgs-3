From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shell: hardcode coreutils stat
Date: Sat, 24 Aug 2019 03:22:42 +0000
Message-ID: <67372.r279273186@nixpkgs.nixlore.dev>
In-Reply-To: <67372@nixpkgs.nixlore.dev>
References: <67372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67372#pullrequestreview-279273186
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was already fixed by fef4dc526f72b9c71695efe535e44e085e34b2e9, since busybox does support `-c` (but not `--printf`), but this change was made after the 19.03 release.
