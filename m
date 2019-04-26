From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: fix build
Date: Fri, 26 Apr 2019 17:40:15 +0000
Message-ID: <60276.c487140728@nixpkgs.nixlore.dev>
In-Reply-To: <60276@nixpkgs.nixlore.dev>
References: <60276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60276#issuecomment-487140728
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also a new major release of spaCy (2.1.0), but this requires bigger changes, including new models. So this is a small change to make the current version work again.
