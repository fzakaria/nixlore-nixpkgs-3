From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd batch command broken
Date: Sat, 14 Oct 2017 21:08:22 +0000
Message-ID: <12392.c336667580@nixpkgs.nixlore.dev>
In-Reply-To: <12392@nixpkgs.nixlore.dev>
References: <12392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12392#issuecomment-336667580
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add this same problem should apply to "atrun" as well, but I doubt anyone uses that. It doesn't make much sense to use with the NixOS module since it runs the atd service, and without the NixOS module the setuid wrapper isn't installed in the first place.
