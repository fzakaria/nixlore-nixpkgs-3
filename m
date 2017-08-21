From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Empy array workaround for native stdenv
Date: Mon, 21 Aug 2017 17:20:07 +0000
Message-ID: <28415.c323802907@nixpkgs.nixlore.dev>
In-Reply-To: <28415@nixpkgs.nixlore.dev>
References: <28415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28415#issuecomment-323802907
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I've come across this problem when using native stdEnv on linux and in
this case the ld-wrapper points to the system /bin/bash
