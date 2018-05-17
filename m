From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to revive rpm-14.3 alongside rpm-14.4
Date: Thu, 17 May 2018 15:34:16 +0000
Message-ID: <40683.c389909587@nixpkgs.nixlore.dev>
In-Reply-To: <40683@nixpkgs.nixlore.dev>
References: <40683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40683#issuecomment-389909587
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this will depend on whether there is a legitimate reason to need that missing header from librpm-so.7. If it's a trivial change, it seems like we can expect other packages to update to rpm 14.4 fairly quickly. Otherwise we may need to revive the old version (of course we will also need to add old versions of rpm dependencies as well).
