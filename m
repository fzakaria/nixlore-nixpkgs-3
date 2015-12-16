From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add helper to lib/attrsets: hasAttrByPath
Date: Wed, 16 Dec 2015 14:49:51 +0000
Message-ID: <11455.c165131225@nixpkgs.nixlore.dev>
In-Reply-To: <11455@nixpkgs.nixlore.dev>
References: <11455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11455#issuecomment-165131225
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems unfortunate that `hasAttrByPath` can't be expressed cleanly in terms of `attrByPath`, yet has almost exactly the same shape of logic.
