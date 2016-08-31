From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python: split buildPythonPackage into two functions
Date: Wed, 31 Aug 2016 18:24:43 +0000
Message-ID: <18143.c243855402@nixpkgs.nixlore.dev>
In-Reply-To: <18143@nixpkgs.nixlore.dev>
References: <18143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18143#issuecomment-243855402
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. 

A bit more about the naming. Looking at what the current `mkDerivation` and `buildPythonPackage` do, could you imagine better names for the both? These two names (or `mkPythonDerivation`) are quite different but they completely don't explain what their difference is.
