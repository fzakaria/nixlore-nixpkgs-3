From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: pond
Date: Sun, 16 Nov 2014 06:09:44 +0000
Message-ID: <4372.c63206383@nixpkgs.nixlore.dev>
In-Reply-To: <4372@nixpkgs.nixlore.dev>
References: <4372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4372#issuecomment-63206383
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think only the `"Custom"` in license think bothers me: it gives 0 information. If it's a license used in more places then look into adding it to `lib.licenses` and if not, look into inlining the set inluding the license URL and whether it is free or not (again, look into `lib.licenses` for example, you're looking for stuff that's not `spdx`).

Please ping after you update, GitHub doesn't notify when only commits are changed.
