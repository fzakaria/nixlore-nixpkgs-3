From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Wed, 09 Jan 2019 11:49:45 +0000
Message-ID: <46792.r190685558@nixpkgs.nixlore.dev>
In-Reply-To: <46792@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#pullrequestreview-190685558
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for wrapping this up!

Added some small nitpicks, but this looks very good in general!

@Mic92 I'm not very familiar with the ldap-specifics (ldif files, nixos-specific server startup), so would appreciate if you could take a look at these - also in what could/should be moved to the openldap module directly.
