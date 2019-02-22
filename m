From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] buildPythonPackage: always export `LANG=C.UTF-8`
Date: Fri, 22 Feb 2019 18:12:47 +0000
Message-ID: <55826.c466492285@nixpkgs.nixlore.dev>
In-Reply-To: <55826@nixpkgs.nixlore.dev>
References: <55826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55826#issuecomment-466492285
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Darwin we can use the approach as in https://github.com/NixOS/nixpkgs/commit/8220b5bac8e934e8d6c6cc3510f3ed33b1bd2a50 for now.
