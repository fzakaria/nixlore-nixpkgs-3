From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: Fix qt4 build
Date: Thu, 07 Nov 2019 20:15:14 +0000
Message-ID: <71646.c551245100@nixpkgs.nixlore.dev>
In-Reply-To: <71646@nixpkgs.nixlore.dev>
References: <71646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71646#issuecomment-551245100
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~In contrast to #70391, this PR does not remove the `broken = !withQt5` attribute from meta in qscintilla/default.nix.  Is that intended?~

**EDIT:** Ah nevermind. In this branch, it was already gone, it seems.
