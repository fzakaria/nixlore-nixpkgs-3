From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.protobuf doesn't install native libraries
Date: Tue, 16 Feb 2016 22:03:23 +0000
Message-ID: <13043.c184892790@nixpkgs.nixlore.dev>
In-Reply-To: <13043@nixpkgs.nixlore.dev>
References: <13043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13043#issuecomment-184892790
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's supposed to be `--install-option="--cpp_implementation"` since we're using pip to install the wheel. https://github.com/google/protobuf/issues/539
This propagated the option to `setup.py`.
