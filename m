From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: Try to use build with Qt5
Date: Wed, 20 Mar 2019 16:44:16 +0000
Message-ID: <57950.c474923381@nixpkgs.nixlore.dev>
In-Reply-To: <57950@nixpkgs.nixlore.dev>
References: <57950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57950#issuecomment-474923381
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so what I have right now is:

* It builds with `libsForQt512` but without GUI because `qcollectiongenerator` cannot be found somehow
* It builds (with gui) for `libsForQt511`
* It builds (with gui) for `libsForQt59`

So I assume I should package it with 5.11 and do what I suggested above. I will do that tomorrow, though.
