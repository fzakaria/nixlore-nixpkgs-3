From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Agda: 2.4.2.3 -> 2.5.1
Date: Sat, 21 May 2016 19:53:02 +0000
Message-ID: <15595.c220797109@nixpkgs.nixlore.dev>
In-Reply-To: <15595@nixpkgs.nixlore.dev>
References: <15595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15595#issuecomment-220797109
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the update breaks some old packages from 2014. Some of the Agda packages seem to be obsolete (`agda-base` replaced by `HoTT-Agda`, `Agda-Sheaves` replaced by `constructive-sheaf-semantics`). Should I go through them all and set `broken = true`?
