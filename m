From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: buildPyPIPackage and buildPyPIApplication
Date: Fri, 18 Nov 2016 07:51:53 +0000
Message-ID: <20498.c261469715@nixpkgs.nixlore.dev>
In-Reply-To: <20498@nixpkgs.nixlore.dev>
References: <20498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20498#issuecomment-261469715
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Also, because we could now start using `pname` and `version` that also makes it easier to eventually require that as input to `buildPythonPackage` itself.
