From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.7 -> 3.8
Date: Mon, 18 May 2020 14:46:38 +0000
Message-ID: <87014.c630231609@nixpkgs.nixlore.dev>
In-Reply-To: <87014@nixpkgs.nixlore.dev>
References: <87014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87014#issuecomment-630231609
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bhipple do you think we could pin protobuf to `protobuf3_11` and use `protobuf3_8` just in the tensorflow expression?

This could cause conflicts if a python environment requires both ``pythonPackages.protobuf`` and ``pythonPackages.tensorflow``, depending on which version ``pythonPackages.protobuf`` uses.
