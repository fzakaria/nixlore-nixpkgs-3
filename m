From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ablog: init at 0.8.4
Date: Fri, 12 May 2017 14:49:12 +0000
Message-ID: <25732.c301097651@nixpkgs.nixlore.dev>
In-Reply-To: <25732@nixpkgs.nixlore.dev>
References: <25732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25732#issuecomment-301097651
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please read the header of the file you modified.

ABlog is an application / Python cli tool so (if I understood correctly) I need to move away from this module that contains only libraries, and build with ``buildPythonApplication`` in the proper module for stand-alone applications.

BTW as partial excuse, in this module there is also Sphinx, from which ABlog is derived, and so I considered (faulty) as the right place. Sorry.

I will update within few days, and I will integrate also the other change requests.
