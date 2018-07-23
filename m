From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipit-gtk3: init at 20180725
Date: Mon, 23 Jul 2018 15:17:41 +0000
Message-ID: <42598.c407094903@nixpkgs.nixlore.dev>
In-Reply-To: <42598@nixpkgs.nixlore.dev>
References: <42598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42598#issuecomment-407094903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I would just use the old expression and add https://github.com/IvanMalison/ClipIt/commit/9741c39382a3f6e4c03eac6905a49794d07c465a.patch to `patches` with `fetchpatch`.
