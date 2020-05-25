From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 13:57:33 +0000
Message-ID: <76542.c633585511@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633585511
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I'd be relatively strict

Personally, I'd also prefer that

> but probably tolerate underscores inside words

Then let's allow it for legacy reasons but don't document it in the option as it is not recommended. IMO that sounds like a good idea.

**Edit:** I should've maybe used "backward compatibility" instead of "legacy" (see next comment). What I basically meant is in case someone used underscores in `networking.hostName` before and wants to keep that.
