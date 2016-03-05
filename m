From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapor: init at 0.2.3
Date: Sat, 05 Mar 2016 12:30:05 +0000
Message-ID: <13544.c192634575@nixpkgs.nixlore.dev>
In-Reply-To: <13544@nixpkgs.nixlore.dev>
References: <13544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13544#issuecomment-192634575
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, I have just built and tested it and everything works as expected :+1:
The derivation lacks a maintainer. Since you are already maintaining your recent love related packages I guess that you have just missed adding yourself. Further `unzip` isn't used anywhere and can be removed from the argument list in line 1.
