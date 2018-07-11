From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] haskell: add core libraries logic to remove need for global package db
Date: Wed, 11 Jul 2018 17:19:09 +0000
Message-ID: <43300.c404246623@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300#issuecomment-404246623
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, those multiple outputs are just a technical detail, it is actually a _good_ thing that there is no easy way to discover them. They are intended to be used only as top-level haskell packages set attributes.
