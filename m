From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] coreutils: 8.27 -> 8.28
Date: Mon, 04 Sep 2017 15:18:55 +0000
Message-ID: <28891.c326986307@nixpkgs.nixlore.dev>
In-Reply-To: <28891@nixpkgs.nixlore.dev>
References: <28891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28891#issuecomment-326986307
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This completely breaks Darwin on 17.09 and staging, for what it's worth 😄 only because we had a patch from this version that doesn't apply cleanly anymore.
