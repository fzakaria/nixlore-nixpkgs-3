From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Tue, 16 May 2017 07:29:56 +0000
Message-ID: <25658.c301699354@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-301699354
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ptival This PR does not update existing derivations, but rather introduce new ones at version 0.9 under the prefix `ocamlPackages.janeStreet`. So if you start by `with ocamlPackages_latest; with janeStreet;` you should get version 0.9 in priority, but if you just start by `with ocamlPackages_latest;` you will get version 133.33 in priority.
