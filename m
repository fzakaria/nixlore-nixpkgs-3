From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-*-bin: updates
Date: Thu, 08 Jun 2017 13:05:08 +0000
Message-ID: <26462.c307096909@nixpkgs.nixlore.dev>
In-Reply-To: <26462@nixpkgs.nixlore.dev>
References: <26462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26462#issuecomment-307096909
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c tnx for the pointer. i just ``inherit gtk3`` in ``firefox-bin/default.nix`` (see last commit in this PR) and that fixed the problem. would this be ok solution?
