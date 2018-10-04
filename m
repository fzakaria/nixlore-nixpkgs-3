From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzzFull: 1.8.8 -> 1.9.0
Date: Thu, 04 Oct 2018 03:57:04 +0000
Message-ID: <47046.c426877213@nixpkgs.nixlore.dev>
In-Reply-To: <47046@nixpkgs.nixlore.dev>
References: <47046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47046#issuecomment-426877213
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please blacklist `harfbuzzFull`

done. https://github.com/ryantm/nixpkgs-update/commit/754a70363e374bba7a5ceea22a1003584d54375a

If it is possible to determine that an attrPath is a override of another one, then yes, it might be possible to avoid this kind of duplication.
