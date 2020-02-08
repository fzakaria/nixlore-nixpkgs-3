From: "MichielDerhaeg" <MichielDerhaeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails when going out of sleep
Date: Sat, 08 Feb 2020 08:19:57 +0000
Message-ID: <79514.c583715221@nixpkgs.nixlore.dev>
In-Reply-To: <79514@nixpkgs.nixlore.dev>
References: <79514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79514#issuecomment-583715221
X-GitHub-Login: MichielDerhaeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `networking.wireless.interfaces` is configured with the right interface I get:
Could not read interface flags: No such device

In either case, it works fine if I start the service manually.
