From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.22 -> 4.23
Date: Sun, 17 Jun 2018 01:27:04 +0000
Message-ID: <42119.c397848377@nixpkgs.nixlore.dev>
In-Reply-To: <42119@nixpkgs.nixlore.dev>
References: <42119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42119#issuecomment-397848377
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW strace appears to be "moving" to using libdw for unwinding (I believe due to support for more archs), but I'm not at all sure how the two compare in use so keeping things as-is for now.
