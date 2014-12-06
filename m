From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: stack overflow (likely due to infinite loop)
Date: Sat, 06 Dec 2014 14:55:41 +0000
Message-ID: <5243.c65899926@nixpkgs.nixlore.dev>
In-Reply-To: <5243@nixpkgs.nixlore.dev>
References: <5243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5243#issuecomment-65899926
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-option` often fails when called on a derivation, this is a more general problem
