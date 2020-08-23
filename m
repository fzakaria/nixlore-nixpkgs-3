From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift has no effect after logout/re-login
Date: Sun, 23 Aug 2020 09:54:04 +0000
Message-ID: <78350.c678753722@nixpkgs.nixlore.dev>
In-Reply-To: <78350@nixpkgs.nixlore.dev>
References: <78350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78350#issuecomment-678753722
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit late for the party, but if this is still happening to you, can you try if setting `services.redshift.extraOptions = [ "-m drm" ]` helps?
