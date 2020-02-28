From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow fails to build
Date: Fri, 28 Feb 2020 02:03:35 +0000
Message-ID: <81221.c592273818@nixpkgs.nixlore.dev>
In-Reply-To: <81221@nixpkgs.nixlore.dev>
References: <81221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81221#issuecomment-592273818
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #80970 and #81035, this is due to the bump to glibc 2.3
