From: "joamaki" <joamaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Tue, 14 Mar 2017 10:23:43 +0000
Message-ID: <22810.c286379953@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-286379953
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(whoops commented from my work account 'dajmaki', switching to my private one). @LnL7 could you give an example of a conflict? I'm not quite following. 

EDIT: Another problem with my workaround is that if one is building a statically linked executable this will include the dynamic libraries in the closure for no reason.
