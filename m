From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to make configuration assertions about NixOS configurations
Date: Fri, 08 Jan 2016 19:45:40 +0000
Message-ID: <11911.c170104601@nixpkgs.nixlore.dev>
In-Reply-To: <11911@nixpkgs.nixlore.dev>
References: <11911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11911#issuecomment-170104601
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, there is currently no way to check the output of the generated system.  I guess we could add a `checkPhase` to the system derivation.
