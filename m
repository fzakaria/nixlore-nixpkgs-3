From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Thu, 14 Feb 2019 10:15:22 +0000
Message-ID: <55510.c463571682@nixpkgs.nixlore.dev>
In-Reply-To: <55510@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#issuecomment-463571682
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 replaced all but one sleep with waitUntilSuceeds (no sure what I could match on to find out that service-based cups is actually ready and accepts printing jobs), and also find out about `$machine->name()` with which I could replace the `my name = $machine->succeeds('hostname'); chomp $name;` calls inside the testing function.
