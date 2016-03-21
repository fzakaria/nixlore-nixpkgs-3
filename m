From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not execute unpackPhase
Date: Mon, 21 Mar 2016 16:23:08 +0000
Message-ID: <14076.c199364240@nixpkgs.nixlore.dev>
In-Reply-To: <14076@nixpkgs.nixlore.dev>
References: <14076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14076#issuecomment-199364240
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, got it -- actually it fails not in `buildRustPackage`, but in `fetchcargo`!
