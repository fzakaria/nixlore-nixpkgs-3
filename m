From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: add more dictionaries and some documentation
Date: Sun, 11 Feb 2018 20:20:41 +0000
Message-ID: <34798.c364784422@nixpkgs.nixlore.dev>
In-Reply-To: <34798@nixpkgs.nixlore.dev>
References: <34798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34798#issuecomment-364784422
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any suggestions with what to replace it with? You should have `en_US` in the
profile when installing `en_US-science`.

The closest would be `aspellWithDicts`, for installing individual packages there is nothing else.

> The problem with `aspellWithDicts` is that it does `--set ASPELL_CONF` which breaks the above explanation.

See https://github.com/NixOS/nixpkgs/pull/34856. 

> You would need to implement `aspellWithDictsAndConfig` to make this work. This is outside of scope of this PR.

Agreed.
