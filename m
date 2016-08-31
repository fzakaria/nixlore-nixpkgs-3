From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python: split buildPythonPackage into two functions
Date: Wed, 31 Aug 2016 17:15:52 +0000
Message-ID: <18143.c243834838@nixpkgs.nixlore.dev>
In-Reply-To: <18143@nixpkgs.nixlore.dev>
References: <18143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18143#issuecomment-243834838
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I second the opposition of `mkDerivation`. I'm not a fan of it with the Haskell ecosystem either. `mkDerivation` to me is a sort of "god function" :stuck_out_tongue_closed_eyes: Honestly I'm not sure what's wrong with `buildPythonPackage`, although I think something like `mkPythonDerivation` is fine too.
