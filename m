From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Never put `buildInputs` and `propagatedBuildInputs` on the PATH
Date: Thu, 17 Aug 2017 17:02:44 +0000
Message-ID: <28325.c323133910@nixpkgs.nixlore.dev>
In-Reply-To: <28325@nixpkgs.nixlore.dev>
References: <28325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28325#issuecomment-323133910
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sort of fundamental change to `mkDerivation` belongs to https://github.com/NixOS/rfcs, I think.
