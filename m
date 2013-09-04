From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: split help/translation files into separate derivation
Date: Wed, 04 Sep 2013 16:48:42 +0000
Message-ID: <899.c23805114@nixpkgs.nixlore.dev>
In-Reply-To: <899@nixpkgs.nixlore.dev>
References: <899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/899#issuecomment-23805114
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't this be solvable by using a linkdir?
1 derivation that outputs core, nl, en, ...
1 derivation that links all of core, and the selected languages into 1 tree.
