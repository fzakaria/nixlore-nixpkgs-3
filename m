From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] substitute: Preserve newlines at the end of file
Date: Sat, 05 Apr 2014 18:48:08 +0000
Message-ID: <1982.c39647253@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982#issuecomment-39647253
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fixed, but the issue of a better solution is still on the table. I've written a tool which should be a drop in replacement for the functionality we already have.
https://github.com/wkennington/substitute

My nixpkgs repo also has a branch with the added derivation, but I don't actually have this incorporated in stdenv yet.
https://github.com/wkennington/nixpkgs/tree/master.substitute
