From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `No module named pkg_resources` in develop mode
Date: Mon, 14 Oct 2019 08:19:51 +0000
Message-ID: <40971.c541547864@nixpkgs.nixlore.dev>
In-Reply-To: <40971@nixpkgs.nixlore.dev>
References: <40971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40971#issuecomment-541547864
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a workaround, I run sudo nix-shell and it seems ok.

That could mutate the store.

This is an old issue, and the Python infra has changed since then, so I am closing this.

@rnhmjoj pretty sure your issue is different, see As a workaround, I run sudo nix-shell and it seems ok.
