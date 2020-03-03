From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Fix #78803
Date: Tue, 03 Mar 2020 00:42:21 +0000
Message-ID: <81475.c593706806@nixpkgs.nixlore.dev>
In-Reply-To: <81475@nixpkgs.nixlore.dev>
References: <81475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81475#issuecomment-593706806
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Should I replace `$prefix` with `${prefix:?}` throughout?
I wasn't entirely sure why it wasn't done everywhere.
