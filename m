From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging: fetchurl failures
Date: Sat, 15 Jul 2017 17:11:40 +0000
Message-ID: <27406.c315548316@nixpkgs.nixlore.dev>
In-Reply-To: <27406@nixpkgs.nixlore.dev>
References: <27406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27406#issuecomment-315548316
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's sometimes done conditionally `= if something then foo else null;`, as adding `null` vars used not to change the derivation hash...
