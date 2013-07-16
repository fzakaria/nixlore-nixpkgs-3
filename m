From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Update to 2.8.11.2
Date: Tue, 16 Jul 2013 09:03:37 +0000
Message-ID: <758.c21029631@nixpkgs.nixlore.dev>
In-Reply-To: <758@nixpkgs.nixlore.dev>
References: <758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/758#issuecomment-21029631
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update broke some builds, most importantly the one for liblapack: http://hydra.nixos.org/build/5543270/nixlog/2/raw.
