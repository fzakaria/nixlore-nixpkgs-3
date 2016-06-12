From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-online-accounts: use wrapGAppsHook instead of own fixup
Date: Sun, 12 Jun 2016 18:26:15 +0000
Message-ID: <16183.c225452368@nixpkgs.nixlore.dev>
In-Reply-To: <16183@nixpkgs.nixlore.dev>
References: <16183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16183#issuecomment-225452368
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for now i'djust like to test

would it make sense for gnome's `callPackage` to check if derivations that are indeed c packages use the common fixup hook ?

my pr isnt against master, so there is no gnome 3.20 yet, is there a preference on proceeding?
