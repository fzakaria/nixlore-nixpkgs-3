From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 16:48:14 +0000
Message-ID: <553364.c5308533288@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5308533288
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816164814.fBm1O5GSNK-1j4XOQP2mgF6-YY2gHLBa4sb8llH837w@z>

loc is better because it's already parsed, that's how `attrByPath` works for example

However, I think it's too late to change `optionAttrSetToDocList` anyway because it's already in the API since too long

But there is no point to denormalize and duplicate info
