From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: openssl: add ubuntu version symbols to openssl-steam
Date: Fri, 25 Nov 2016 23:34:55 +0000
Message-ID: <20721.c263032461@nixpkgs.nixlore.dev>
In-Reply-To: <20721@nixpkgs.nixlore.dev>
References: <20721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20721#issuecomment-263032461
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* This is a huge patch. Could it be fetched using fetchurl instead of keeping it in tree?

* How is this patch going to be maintained? We frequently need to do urgent OpenSSL upgrades so we don't want to have figure out how to update this patch first.

* Maybe this patch can be applied to the OpenSSL used by Steam only? It does not seem relevant anywhere else.
