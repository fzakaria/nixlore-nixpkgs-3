From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: use ibus from i18n.inputMethod
Date: Sun, 04 Mar 2018 17:42:57 +0000
Message-ID: <33731.c370248150@nixpkgs.nixlore.dev>
In-Reply-To: <33731@nixpkgs.nixlore.dev>
References: <33731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33731#issuecomment-370248150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, ibus might be required on Wayland according to https://github.com/NixOS/nixpkgs/pull/17532#issuecomment-237956139. We might need https://github.com/eqyiel/nixpkgs/commit/16e43d9947f6e2a8d8cf870f16a7f88a6a245d0a after all. But we can add it when it comes to that.
