From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] merriweather{,-sans}: add new fonts
Date: Tue, 11 Feb 2020 20:41:40 +0000
Message-ID: <79686.c584841198@nixpkgs.nixlore.dev>
In-Reply-To: <79686@nixpkgs.nixlore.dev>
References: <79686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79686#issuecomment-584841198
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `stdenvNoCC` to cut down on extraneous rebuilds.

@GrahamcOfBorg build merriweather merriweather-sans
