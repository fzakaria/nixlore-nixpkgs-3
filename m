From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.python27Packages.Babel tests fail with unicode error
Date: Mon, 30 Dec 2019 09:06:56 +0000
Message-ID: <74904.c569620482@nixpkgs.nixlore.dev>
In-Reply-To: <74904@nixpkgs.nixlore.dev>
References: <74904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74904#issuecomment-569620482
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed d64a456aad9b11628837817d1a64420816bdafcc to `python-unstable` which hopefully lands in the new `staging-next` today. Note I did not test with Musl. I could imagine we would need a change in `buildPythonPackage` instead.
