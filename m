From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afew: 1.3.0 -> 2.0.0
Date: Sun, 16 Jun 2019 11:38:58 +0000
Message-ID: <63194.c502444347@nixpkgs.nixlore.dev>
In-Reply-To: <63194@nixpkgs.nixlore.dev>
References: <63194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63194#issuecomment-502444347
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backported to 19.03 in 2df2efc5266 - we already switched to python 3 in nixpkgs a long time ago, and removing the remaining somewhat-already-broken python 2 support was the major reason for that major version bump.
