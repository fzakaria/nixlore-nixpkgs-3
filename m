From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.table: 1.9.20 -> 1.9.21
Date: Tue, 19 Mar 2019 02:20:34 +0000
Message-ID: <53080.c474172186@nixpkgs.nixlore.dev>
In-Reply-To: <53080@nixpkgs.nixlore.dev>
References: <53080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53080#issuecomment-474172186
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar It is just executables, but I tried adding `wrapGAppsHook` to `nativeBuildInputs` but it didn't solve the issue. Possibly `gconf` is involved too, though it's difficult to find the time to work it out right now.
