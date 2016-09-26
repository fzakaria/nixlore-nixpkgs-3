From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create top-level fonts namespace
Date: Mon, 26 Sep 2016 00:38:33 +0000
Message-ID: <18928.c249457300@nixpkgs.nixlore.dev>
In-Reply-To: <18928@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928#issuecomment-249457300
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think another nice cleanup would be removing `font` or `fonts` suffixes, since these are now in a `fonts` attrset, e.g. `fonts.dejavu-fonts` to simply `fonts.dejavu`. (Likely the filenames could be cleaned up as well to match the attribute names.)
