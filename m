From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] Remove binary blobs
Date: Mon, 09 Jul 2018 19:36:10 +0000
Message-ID: <43263.c403595337@nixpkgs.nixlore.dev>
In-Reply-To: <43263@nixpkgs.nixlore.dev>
References: <43263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43263#issuecomment-403595337
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Practically speaking, I can't imagine we'll want to be building all the variations of the beta / nightly releases of each of these packages on Hydra, and nobody will want to be building them locally (looking at many hours of builds). I think these bins are reasonable. I think they are valuable.

_edit_ I'm also concerned about losing possible i18n improvements the -bin FF packages provide over what we have packaged.
