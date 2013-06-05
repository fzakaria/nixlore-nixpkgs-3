From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Submit/craff patches
Date: Wed, 05 Jun 2013 21:44:58 +0000
Message-ID: <582.c19010951@nixpkgs.nixlore.dev>
In-Reply-To: <582@nixpkgs.nixlore.dev>
References: <582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582#issuecomment-19010951
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok for renaming the .nix file for 1.3.x. I will do it shortly. 

However, for important server software (kerberos server, ldap server, ...), it seems strange to me to upgrade to a new version without letting people reinstalling the old one, at least for some time. Now 1.5.2 is fine for me. I just do not wan't to break a server configuration somewhere, because of a (possibly new) incompatibility, let's say between the newest heimdal and some old MIT kerberos. This is even useful for debugging purpose by allowing people to test if a problem is due to the new version. 

This said, if you still tell me to remove 1.3.3, I will do it.
