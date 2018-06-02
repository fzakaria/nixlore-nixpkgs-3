From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper.sh: Add --export flag
Date: Sat, 02 Jun 2018 17:45:38 +0000
Message-ID: <41369.c394104548@nixpkgs.nixlore.dev>
In-Reply-To: <41369@nixpkgs.nixlore.dev>
References: <41369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41369#issuecomment-394104548
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: from me. I don't think this new flag is useful in enough cases to justify its addition.
You can achieve the same effect by  `--run "export VAR"` , see https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-393972947.
