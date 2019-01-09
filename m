From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Wed, 09 Jan 2019 06:17:24 +0000
Message-ID: <17886.c452584555@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-452584555
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self for next update:
- try out structured attrs mode
- use `${placeholder "out"}` and friends more to cut down on manual `preConfigure` changing the `cmakeFlags` array
- do something similar for meson? based on a quick glance at #53222
