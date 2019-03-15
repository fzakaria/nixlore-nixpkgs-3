From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.table: 1.9.20 -> 1.9.21
Date: Fri, 15 Mar 2019 23:41:36 +0000
Message-ID: <53080.c473473865@nixpkgs.nixlore.dev>
In-Reply-To: <53080@nixpkgs.nixlore.dev>
References: <53080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53080#issuecomment-473473865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it just executables (no loadable modules)? Then adding `wrapGAppsHook` should work.
