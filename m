From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/make-test: don't pick up impure overlays
Date: Sat, 07 Dec 2019 21:03:51 +0000
Message-ID: <75170.c562886376@nixpkgs.nixlore.dev>
In-Reply-To: <75170@nixpkgs.nixlore.dev>
References: <75170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75170#issuecomment-562886376
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several nixos tests also imported nixpkgs but left out the overlays argument (impure). Added a 2nd commit to fix those.
