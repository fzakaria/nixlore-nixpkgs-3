From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Mon, 25 Aug 2014 19:06:23 +0000
Message-ID: <3783.c53312308@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53312308
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disallowReferences seems less secure than a recursive allowedReferences. Can't allowedReferencesRec be implemented in nix then?
