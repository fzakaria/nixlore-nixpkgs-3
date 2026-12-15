From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather: Move wrapPython from nativeBuildInputs to buildInputs
Date: Tue, 15 Dec 2026 09:02:03 +0000
Message-ID: <480617.c7729390350@nixpkgs.nixlore.dev>
In-Reply-To: <480617@nixpkgs.nixlore.dev>
References: <480617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480617#issuecomment-7729390350
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3772088065 says:
> And a workaround for each individual package can be applied as in this commit:
> 
> https://github.com/NixOS/nixpkgs/commit/314d9b4fa7989682742bab60c8eab5a71cde088a

This doesn't look to be shaped like that workaround (not using `pkgsHostTarget` in `nativeBuildInputs`).
