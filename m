From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package/Service: Pleroma
Date: Sun, 27 Sep 2020 07:35:05 +0000
Message-ID: <62820.c699598441@nixpkgs.nixlore.dev>
In-Reply-To: <62820@nixpkgs.nixlore.dev>
References: <62820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62820#issuecomment-699598441
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I created a derivation and NixOS module on top of the OTP release (binary release).

I'm using it to run my personal Pleroma instance. It's not perfect yet but it does the job for me.

The code lives here for now: https://git.alternativebit.fr/NinjaTrappeur/pleroma-otp-nixos

I'm planning to upstream that to Nixpkgs in a near future, any feedback is welcome, especially on the open questions listed here: https://git.alternativebit.fr/NinjaTrappeur/pleroma-otp-nixos/src/commit/75ef83fc3c9a2024bdbab98524be69987c470560/readme.md#user-content-open-questions
