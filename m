From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_server: 3.0.13.6 -> 3.3.0
Date: Sat, 25 Aug 2018 09:24:34 +0000
Message-ID: <45161.c415956148@nixpkgs.nixlore.dev>
In-Reply-To: <45161@nixpkgs.nixlore.dev>
References: <45161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45161#issuecomment-415956148
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would mean you need to set `enable` and `acceptLicense` separatly to enable this module. I'm not sure how this case is handled in nixpkgs before.. 
For other unfree software I think the license gets accepted implicitly.
