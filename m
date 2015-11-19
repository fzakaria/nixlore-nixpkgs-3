From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Thu, 19 Nov 2015 15:52:10 +0000
Message-ID: <11086.c158097936@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-158097936
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed most of the failures on `python*Packages` attrset, I've now expanded the job to test all uses of `buildPythonPackage` in nixpkgs.
