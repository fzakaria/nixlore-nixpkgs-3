From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.2.25 -> 1.2.26
Date: Thu, 14 Jun 2018 15:51:06 +0000
Message-ID: <41655.c397344688@nixpkgs.nixlore.dev>
In-Reply-To: <41655@nixpkgs.nixlore.dev>
References: <41655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41655#issuecomment-397344688
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in https://github.com/NixOS/nixpkgs/commit/31b4bfe649ce92b1a74dbc464f16c542c32e9043 because this update broke `libreoffice`: https://github.com/NixOS/nixpkgs/issues/37619#issuecomment-397309605.
