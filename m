From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a python package without adding it to PYTHONPATH
Date: Tue, 09 Aug 2016 06:34:49 +0000
Message-ID: <11423.c238465989@nixpkgs.nixlore.dev>
In-Reply-To: <11423@nixpkgs.nixlore.dev>
References: <11423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11423#issuecomment-238465989
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a python package whose bin folder I need in my PATH, but is otherwise not imported as a python module.

In https://github.com/NixOS/nixpkgs/pull/16672 I proposed to create a `buildEnv` for each application, and then another derivation that symlinks the binaries.
