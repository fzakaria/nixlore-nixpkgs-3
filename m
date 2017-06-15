From: "vaartis" <vaartis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd service: fix mod_perl by refering to apacheHttpdPackages
Date: Thu, 15 Jun 2017 10:53:34 +0000
Message-ID: <26579.c308697879@nixpkgs.nixlore.dev>
In-Reply-To: <26579@nixpkgs.nixlore.dev>
References: <26579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26579#issuecomment-308697879
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  did you check already that perl works now

Yep, adding it to system packages works at least. I dont really know how to change the main source of expressions in `configuration.nix`...
> i wonder if this should be unified

mod_perl's definition it just kinda long, probably that's the reason it is defined with let, not inline
