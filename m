From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Spacy
Date: Tue, 13 Mar 2018 15:03:48 +0000
Message-ID: <36899.c372697162@nixpkgs.nixlore.dev>
In-Reply-To: <36899@nixpkgs.nixlore.dev>
References: <36899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36899#issuecomment-372697162
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add yourself to `maintainers/maintainer-list.nix` so that `lib.maintainers.aborsu` is defined (that's what ofborg is complaining about).
