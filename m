From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Sun, 08 Sep 2019 23:06:42 +0000
Message-ID: <64195.c529251095@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-529251095
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I included the non-flakyness patches for sundials 4, and disabled tests for `sundials_3`, as the patches don't apply cleanly there.

I also bumped scikits-odes to `2.4.0-9-g93075ae`, containing the aarch64 and macos patches from https://github.com/bmcage/odes/pull/104 and https://github.com/bmcage/odes/pull/105.
