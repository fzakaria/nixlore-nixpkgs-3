From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/docbook-xsl: update to 1.78.1
Date: Fri, 08 Nov 2013 10:27:15 +0000
Message-ID: <1069.c28053514@nixpkgs.nixlore.dev>
In-Reply-To: <1069@nixpkgs.nixlore.dev>
References: <1069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1069#issuecomment-28053514
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could merge it to `stdenv-updates`. Besides, there is always the option of adding the new version in addition to the previous one and have only systemd pick up the new stylesheets for the time being.
