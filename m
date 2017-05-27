From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkPythonDerivation: obey a dontWrapPythonPrograms attribute
Date: Sat, 27 May 2017 05:48:30 +0000
Message-ID: <26142.c304430002@nixpkgs.nixlore.dev>
In-Reply-To: <26142@nixpkgs.nixlore.dev>
References: <26142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26142#issuecomment-304430002
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle note that, if you want to limit wrapping to only `$out/bin`, then that will soon be the case since I plan to push aa86d9fa7a93023f6c54f45631505375dc628b91.
