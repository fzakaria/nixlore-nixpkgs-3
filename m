From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.table: 1.9.20 -> 1.9.21
Date: Tue, 19 Mar 2019 10:39:11 +0000
Message-ID: <53080.c474298385@nixpkgs.nixlore.dev>
In-Reply-To: <53080@nixpkgs.nixlore.dev>
References: <53080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53080#issuecomment-474298385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the error still the same? I can see that adding `wrapGAppsHook` to `nativeBuildInputs` includes the GSettings schema path in the wrapper and that there are `gschemas.compiled` so everything looks fine.
