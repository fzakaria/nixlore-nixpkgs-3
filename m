From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Wed, 05 Sep 2018 15:14:40 +0000
Message-ID: <45994.c418768628@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-418768628
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. The breakage is due to geoclue now *requiring* an agent to be running. I have an issue open to allow the whitelist to work even if there is no agent running. Go comment on https://gitlab.freedesktop.org/geoclue/geoclue/issues/76 if you'd like this to work.
