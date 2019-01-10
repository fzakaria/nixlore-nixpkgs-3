From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fake hashes
Date: Thu, 10 Jan 2019 17:23:45 +0000
Message-ID: <53754.c453180794@nixpkgs.nixlore.dev>
In-Reply-To: <53754@nixpkgs.nixlore.dev>
References: <53754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53754#issuecomment-453180794
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra done

@7c6f434c @grahamc 
I think what misses in manual is how various ways of getting a hash interfere with security concerns.
I know some people didn't like that Nix hash has to be different from upstream one in some cases. If we point out all security issues, then we can include `lib.fakeSha256` as an example. I'll create a separate doc PR
