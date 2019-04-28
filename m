From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Changelog meta entry
Date: Sun, 28 Apr 2019 18:20:11 +0000
Message-ID: <60371.c487403319@nixpkgs.nixlore.dev>
In-Reply-To: <60371@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371#issuecomment-487403319
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully license always exists (otherwise it is unfree by definition), but homepage can fail to exist and maybe there should be a documented way to make a claim it doesn't exist. I think empty list is better than empty string; no opinion on allowing `null` instead of `[]`.
