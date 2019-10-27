From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Znapzend improvements
Date: Sun, 27 Oct 2019 22:44:09 +0000
Message-ID: <72080.c546742752@nixpkgs.nixlore.dev>
In-Reply-To: <72080@nixpkgs.nixlore.dev>
References: <72080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72080#issuecomment-546742752
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I thought about it, but enabling them could break for people who have e.g. `embedded_data` enabled on the sending side, but disabled on the receiving one, same for other features. I think by default these are off in znapzend because of this too.
