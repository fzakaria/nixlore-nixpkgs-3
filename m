From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Sat, 11 Mar 2023 07:10:23 +0000
Message-ID: <48205.c1464847831@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-1464847831
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is still an issue; while compiling for mega devices works fine it's currently not possible to compile for tiny devices without adding a `-B` argument as described earlier.
