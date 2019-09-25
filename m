From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Wed, 25 Sep 2019 09:16:46 +0000
Message-ID: <67232.c534931683@nixpkgs.nixlore.dev>
In-Reply-To: <67232@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-534931683
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp This will work (already tried it) but the attached documentation is misleading. Since we're not targeting 19.09 anymore this seems fine to me but we have to ensure we fix the documentation if this isn't fixed in systemd before 20.03.
