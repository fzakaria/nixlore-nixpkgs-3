From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Thu, 03 Mar 2016 13:55:38 +0000
Message-ID: <12770.c191769067@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-191769067
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, mvn2nix doesn't even try to build deps from source by default, and in many cases there are deps which are binary only. I'm honestly not sure what is gained by doing deps from source, really, in the java world.
