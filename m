From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materia-theme: 20181115 -> 20181125
Date: Tue, 04 Dec 2018 07:13:47 +0000
Message-ID: <51492.c443995806@nixpkgs.nixlore.dev>
In-Reply-To: <51492@nixpkgs.nixlore.dev>
References: <51492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51492#issuecomment-443995806
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @romildo 
Do you think this could live under `pkgs/data/themes` instead of `misc/themes` ? And be declared in the `### DATA` section of all-packages.nix

I know ATM every other themes are under that top-level misc but it is too generic and it would be logical for themes to live next to icons and fonts and such.
