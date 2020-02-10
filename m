From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Mon, 10 Feb 2020 21:05:11 +0000
Message-ID: <75435.c584353574@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-584353574
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finished to port `1.90.1` version :

 - `libfprint` : Version `1.90.1`
 - `libpam-wrapper` : New dependency for building/testing the software
 - `fprintd` : Version `1.90.1`

Current testing :
 - Worked well for enrolling and using it with on my Lenovo Thinkpad T495 (`06cb:00bd` reader).

The `1.90.x` adds native support for a lot of devices that are already on the market, and I believe it could be good thing to have it in 20.03.
