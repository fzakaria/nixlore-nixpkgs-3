From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python scikitlearn: fails to build since openblas update
Date: Mon, 16 Nov 2015 09:15:19 +0000
Message-ID: <10983.c156962254@nixpkgs.nixlore.dev>
In-Reply-To: <10983@nixpkgs.nixlore.dev>
References: <10983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10983#issuecomment-156962254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scikitlearn checks which version of openblas numpy uses, and sets the path to that one. 
If I am correct, scikitlearn should indeed also have the same version of openblas.
Using 0.2.14 just for scikitlearn therefore does not work. An openblas 0.2.14 is needed for numpy/scipy/scikitlearn.
#10928
