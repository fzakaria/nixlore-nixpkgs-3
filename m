From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacking: Preserve timestamps when copying files breaks zipfiles
Date: Sat, 30 Jan 2016 09:53:00 +0000
Message-ID: <12663.c177134110@nixpkgs.nixlore.dev>
In-Reply-To: <12663@nixpkgs.nixlore.dev>
References: <12663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12663#issuecomment-177134110
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Canonicalising to 2000 seems confusing to me since we're already canonicalising to 1970 in other places.
