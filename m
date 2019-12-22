From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container network interfaces dependency loop
Date: Sun, 22 Dec 2019 07:12:25 +0000
Message-ID: <75951.c568238388@nixpkgs.nixlore.dev>
In-Reply-To: <75951@nixpkgs.nixlore.dev>
References: <75951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75951#issuecomment-568238388
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think interfaces should be brought up as soon as the device appears, since that is the logical dependency.
