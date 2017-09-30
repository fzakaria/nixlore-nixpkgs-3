From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: bytecode in /bin
Date: Sat, 30 Sep 2017 13:39:58 +0000
Message-ID: <29896.c333309250@nixpkgs.nixlore.dev>
In-Reply-To: <29896@nixpkgs.nixlore.dev>
References: <29896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29896#issuecomment-333309250
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having given it some thought I think we should add a default option in the `fixupPhase` of `buildPythonPackage` to remove bytecode that is present in `/bin`. While its understandable why these files are created, they do not not belong there.
