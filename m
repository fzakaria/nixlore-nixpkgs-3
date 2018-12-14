From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 16:42:13 +0000
Message-ID: <51971.c447381373@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447381373
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it's not clear to me why *nixpkgs* should be making this decision in any case. The haskell ecosystem has decided it should be a warning, why should we overrule that here? If it's the wrong call we should change it upstream... It's not like nix itself makes this situation any worse than it would be otherwise.
