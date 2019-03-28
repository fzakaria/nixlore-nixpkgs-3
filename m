From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio: fix build on Darwin
Date: Thu, 28 Mar 2019 13:07:42 +0000
Message-ID: <58456.c477586968@nixpkgs.nixlore.dev>
In-Reply-To: <58456@nixpkgs.nixlore.dev>
References: <58456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58456#issuecomment-477586968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk Did you make upstream aware of this issue?

@GrahamcOfBorg build pythonPackages.grpcio python3Packages.grpcio pythonPackages.grpcio-tools python3Packages.grpcio-tools python3Packages.tensorflow pythonPackages.tensorflow
