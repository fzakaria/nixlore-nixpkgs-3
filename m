From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebKitGtk needs an update
Date: Thu, 28 Jul 2016 13:11:48 +0000
Message-ID: <17308.c235889983@nixpkgs.nixlore.dev>
In-Reply-To: <17308@nixpkgs.nixlore.dev>
References: <17308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17308#issuecomment-235889983
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not reasonable to ask people to go through that ... For webkitgtk to be somewhat maintainable, I think we just need to agree that releases that claim no api breaking changes can be pushed untested. For potential api breakage, we need a dedicated Hydra job that can test the build for us. Given webkitgtk's track record, not staying on upstream's recommended release version is just asking for a security disaster.

I think we also need to seriously consider what to do about stuff that still relies on webkitgtk 2.4.
