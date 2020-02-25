From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upnp tests: NAT-PMP support and improvements
Date: Tue, 25 Feb 2020 07:24:56 +0000
Message-ID: <80984.r363916172@nixpkgs.nixlore.dev>
In-Reply-To: <80984@nixpkgs.nixlore.dev>
References: <80984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80984#pullrequestreview-363916172
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This certainly looks like an improvement :+1:. Only a minor optional suggestion, I'd personally rename `server` to `internalServer` and `client` to `externalClient`, just to match their `*Address` variables.

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
