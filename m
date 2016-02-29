From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joseki: dead source, codehaus.org and wrong url sourceforge.net
Date: Mon, 29 Feb 2016 13:07:08 +0000
Message-ID: <13508.c190202709@nixpkgs.nixlore.dev>
In-Reply-To: <13508@nixpkgs.nixlore.dev>
References: <13508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13508#issuecomment-190202709
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Yup, that's it. Seems to work great (with the disclaimer that I haven't really used fuseki much in the past)

Jetty https://github.com/NixOS/nixpkgs/blob/9220f03d08e4ba914605256aa22ef2a67a9a21ac/pkgs/servers/http/jetty/6.1/default.nix#L4 will still have trouble though, but maybe that should have a separate ticket. 6.1 seems to be a very old version too.

Is there a policy on who close the issue?
