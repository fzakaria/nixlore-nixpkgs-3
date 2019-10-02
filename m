From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: cairo-1.16.0: 2 advisories
Date: Wed, 02 Oct 2019 08:25:36 +0000
Message-ID: <70083.c537390849@nixpkgs.nixlore.dev>
In-Reply-To: <70083@nixpkgs.nixlore.dev>
References: <70083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70083#issuecomment-537390849
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of these CVEs don't have upstream patches at this point. I couldn't find a patch in either RHEL or Debian either. Not sure how you want to track these (should probably not be whitelisted... the issues seem to be real) but at this point no-op for nixos.
