From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Thu, 31 Jan 2019 14:47:37 +0000
Message-ID: <54863.r198628004@nixpkgs.nixlore.dev>
In-Reply-To: <54863@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#pullrequestreview-198628004
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
Just a note: I didn’t check the effect of the WALLABAG_DATA environment variable, so I may be wrong, but wallabag install expects to be able write to: ./var, ./data (sqlite database) and ./web/assets (for thumbnail images).

Could you check that modifying only WALLABAG_DATA is enough to handle the three locations?
