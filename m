From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lip: init at 1.1.0
Date: Tue, 29 Jan 2019 12:49:42 +0000
Message-ID: <52944.c458527800@nixpkgs.nixlore.dev>
In-Reply-To: <52944@nixpkgs.nixlore.dev>
References: <52944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52944#issuecomment-458527800
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda  I think `nativeBuildInputs` would do the job ?
I think it should not be in `python-packages.nix`,  since most of the people would use it as a binary to convert form Json to yaml and not  as a package in other python code. But, it is up to you and @FRidh to decide.
