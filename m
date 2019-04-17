From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: put patches in all derivations
Date: Wed, 17 Apr 2019 20:52:23 +0000
Message-ID: <59755.c484256849@nixpkgs.nixlore.dev>
In-Reply-To: <59755@nixpkgs.nixlore.dev>
References: <59755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59755#issuecomment-484256849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: This will also prevent Linux rebuilds when adding a Darwin-only patch to an expression without `patches`.
