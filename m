From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] casync: init at 2-152-ge4a3c5e
Date: Sun, 24 Jun 2018 23:26:45 +0000
Message-ID: <42541.c399797492@nixpkgs.nixlore.dev>
In-Reply-To: <42541@nixpkgs.nixlore.dev>
References: <42541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42541#issuecomment-399797492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to `patchShebangs build/test-script.sh` in `postPatch` (it has `/bin/bash` in shebang).
