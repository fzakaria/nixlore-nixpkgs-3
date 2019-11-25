From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless nixos module name leads to confusion
Date: Mon, 25 Nov 2019 19:48:25 +0000
Message-ID: <73942.c558312387@nixpkgs.nixlore.dev>
In-Reply-To: <73942@nixpkgs.nixlore.dev>
References: <73942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73942#issuecomment-558312387
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We spoke about that during the NixOS networkd meetup aswell (notes still pending to be uploaded to discourse), but yes, this is really unintuitive, and should be moved to `services.(wpa_)supplicant` .
