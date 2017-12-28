From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flink: 1.3.2 -> 1.4.0
Date: Thu, 28 Dec 2017 19:34:00 +0000
Message-ID: <33143.c354344452@nixpkgs.nixlore.dev>
In-Reply-To: <33143@nixpkgs.nixlore.dev>
References: <33143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33143#issuecomment-354344452
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the exact convention here, i.e. which of the scripts should be placed in `/bin` additionally to the main entrypoint `flink` (which is already there)? I am asking because initially I put all of them there, but this was refactored in https://github.com/NixOS/nixpkgs/pull/32036/commits/dcd9d9f6188d3adb6f2092f04edfcd0b2b640225.
