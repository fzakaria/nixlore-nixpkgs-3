From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent and sprawly NixOS image/system builder scripts
Date: Tue, 02 Nov 2021 12:54:45 +0000
Message-ID: <23052.c957504602@nixpkgs.nixlore.dev>
In-Reply-To: <23052@nixpkgs.nixlore.dev>
References: <23052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23052#issuecomment-957504602
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the right place, but would it be possible to add support for custom partitioning scripts? `make-disk-image.nix` would be great to generate images e.g. for personal machines if it allowed the `parted` script to be overriden or extended to accommodate other partition layouts like adding extra partitions or setting labels.
