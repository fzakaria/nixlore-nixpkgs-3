From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: enable tp_smapi for old ThinkPads
Date: Mon, 25 Dec 2017 14:16:13 +0000
Message-ID: <33026.c353872158@nixpkgs.nixlore.dev>
In-Reply-To: <33026@nixpkgs.nixlore.dev>
References: <33026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33026#issuecomment-353872158
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's hard to detect all the possible hardware correctly I'd rather delegate this to the user. Maybe it could be worth mentioning  [nixos-hardware](https://github.com/NixOS/nixos-hardware) and its usage in the NixOS manual.
I think this also applies to #33027 and #33033
