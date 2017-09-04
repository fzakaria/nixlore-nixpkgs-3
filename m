From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proggyfonts: fix output hash
Date: Mon, 04 Sep 2017 15:48:37 +0000
Message-ID: <28960.c326991697@nixpkgs.nixlore.dev>
In-Reply-To: <28960@nixpkgs.nixlore.dev>
References: <28960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28960#issuecomment-326991697
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your patch worked for me. Unfortunately, this doesn't actually address the underlying cause of this kind of non-determinism.
