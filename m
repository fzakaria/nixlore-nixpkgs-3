From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.12.4 -> 1.13.0, riot-{web,desktop}: 1.6.0 -> 1.6.1
Date: Wed, 20 May 2020 12:38:52 +0000
Message-ID: <88171.c631447427@nixpkgs.nixlore.dev>
In-Reply-To: <88171@nixpkgs.nixlore.dev>
References: <88171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88171#issuecomment-631447427
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ported the `riot-*` updates to stable: 5d12be83a63e471cd64b0947bef04b934992d7e2, 0436b0d8a2484c0fbea8e1712109e9e2a38ca096

Also opened a backport PR for `matrix-synapse` since this the release has some non-trivial changes and I'd prefer to get a review on this first.
