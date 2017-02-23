From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we make it easier to make a derivation with no source?
Date: Thu, 23 Feb 2017 06:22:48 +0000
Message-ID: <23099.c281905836@nixpkgs.nixlore.dev>
In-Reply-To: <23099@nixpkgs.nixlore.dev>
References: <23099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23099#issuecomment-281905836
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could pass `unpackPhase = "true";`. In other cases an option might be `pkgs.runCommand`.
