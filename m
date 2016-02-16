From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: http-only, and https-enabled mirror list for tarballs.nixos.org
Date: Tue, 16 Feb 2016 05:38:31 +0000
Message-ID: <2289.c184528352@nixpkgs.nixlore.dev>
In-Reply-To: <2289@nixpkgs.nixlore.dev>
References: <2289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2289#issuecomment-184528352
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since tarballs.nixos.org is on CloudFront, the only real realm of possible failure is if the domain expires or DNS gets mucked up. That seems within the realm of acceptable risk. Secondly, tarballs.nixos.org already seems to support http and https, so I'm not sure what the enhancement is to be made here.
