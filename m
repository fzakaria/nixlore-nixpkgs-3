From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 14 May 2020 11:45:46 +0000
Message-ID: <87814.c628579764@nixpkgs.nixlore.dev>
In-Reply-To: <87814@nixpkgs.nixlore.dev>
References: <87814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87814#issuecomment-628579764
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests for cffi seem to fail on Linux. Can't find the `m` math library. This used to be the case on Darwin because its called differently there, but for that we have a patch.
