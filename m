From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with package collisions
Date: Mon, 16 Jul 2018 09:35:36 +0000
Message-ID: <43573.c405194193@nixpkgs.nixlore.dev>
In-Reply-To: <43573@nixpkgs.nixlore.dev>
References: <43573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43573#issuecomment-405194193
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll most likely get a mixture, where some of the compiled code will look into the build-time numpy, and the rest in the run-time numpy. Just use grep to find references. This is asking for trouble.
