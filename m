From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: treewide: Always prefix compilers
Date: Tue, 07 Aug 2018 15:22:19 +0000
Message-ID: <44583.c411095565@nixpkgs.nixlore.dev>
In-Reply-To: <44583@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583#issuecomment-411095565
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NAK for removing unprefixed `gcc`, `clang` from native compilation. `stdenv` stands for "standard environment", and that's what it should stay, standard.
