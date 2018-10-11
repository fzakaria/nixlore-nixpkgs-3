From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeOverridable: Propagate function arguments
Date: Thu, 11 Oct 2018 21:21:38 +0000
Message-ID: <47535.c429123010@nixpkgs.nixlore.dev>
In-Reply-To: <47535@nixpkgs.nixlore.dev>
References: <47535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47535#issuecomment-429123010
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp As I expected, the evaluation succeeds with this simple fix. I'm for merging it like this, the eval issue there only arised due to a special combination and the fix makes sense.
