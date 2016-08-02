From: "adolfogc" <adolfogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qt57: add darwin support + add new modules
Date: Tue, 02 Aug 2016 02:50:08 +0000
Message-ID: <17328.c236779361@nixpkgs.nixlore.dev>
In-Reply-To: <17328@nixpkgs.nixlore.dev>
References: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328#issuecomment-236779361
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks for explaining the difference between buildInputs and propagatedBuildInputs and their relationship to runtime dependencies. Regarding the other (difference between buildInputs and nativeBuildInputs) what is the action to take? Is it a good idea to rename nativeBuildInputs to buildInputs? My understanding is that they get both combined in a single list.

(I fixed the link above, it was [this discussion](https://github.com/NixOS/nixpkgs/issues/4855)).
