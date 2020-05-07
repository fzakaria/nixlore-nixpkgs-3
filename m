From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.7 -> 3.8
Date: Thu, 07 May 2020 02:49:30 +0000
Message-ID: <87014.c624998021@nixpkgs.nixlore.dev>
In-Reply-To: <87014@nixpkgs.nixlore.dev>
References: <87014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87014#issuecomment-624998021
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this. I ran into an issue with the default version when packaging ``python3Packages.cirq`` (requires ``pythonPackages.protobuf``==``protobuf``>=3.8), and it's difficult to workaround in the Python ecosystem b/c of python environment conflicts.
