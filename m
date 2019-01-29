From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lip: init at 1.1.0
Date: Tue, 29 Jan 2019 10:47:07 +0000
Message-ID: <52944.c458494525@nixpkgs.nixlore.dev>
In-Reply-To: <52944@nixpkgs.nixlore.dev>
References: <52944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52944#issuecomment-458494525
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for pytestunner it is required in the package setup.py

Then it should not be propagated. @FRidh I'm still not whether to use `buildInputs` or `propagatedBuildInputs` in that case.
