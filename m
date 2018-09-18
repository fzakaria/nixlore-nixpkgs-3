From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Tue, 18 Sep 2018 04:39:52 +0000
Message-ID: <46401.c422253148@nixpkgs.nixlore.dev>
In-Reply-To: <46401@nixpkgs.nixlore.dev>
References: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401#issuecomment-422253148
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I've noted elsewhere that at least going to 18.03 with nixos-rebuild works fine from pretty old NixOSes, because nixos-rebuild takes the Nix from the channel being installed and builds the rest of the system with that.
