From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elasticsearchPlugins: add ingest-attachment
Date: Sun, 10 Nov 2019 07:50:19 +0000
Message-ID: <73150.c552171581@nixpkgs.nixlore.dev>
In-Reply-To: <73150@nixpkgs.nixlore.dev>
References: <73150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73150#issuecomment-552171581
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no problem. i'll also remove the 5.x versions since elasticsearch 5.x has been removed. also, i noticed that some of the plugins use `pkgs.fetchurl` instead of `fetchurl` directly so i'll change those.
