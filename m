From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for setupPyDistFlags
Date: Sat, 13 Jul 2019 11:25:01 +0000
Message-ID: <64682.c511114390@nixpkgs.nixlore.dev>
In-Reply-To: <64682@nixpkgs.nixlore.dev>
References: <64682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64682#issuecomment-511114390
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will revert this and we can have another go at it. There are indeed some mistakes regarding `global-option` vs `build-option`.
