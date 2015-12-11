From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Fri, 11 Dec 2015 00:39:42 +0000
Message-ID: <11557.c163796650@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163796650
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going back to https://github.com/NixOS/nixpkgs/pull/11535. It would be sufficient to change the first line in COPYING from "Copyright (c) Eelco Dolstra" to "Copyright (c) the Nixpkgs authors" and there is no need to add an AUTHORS file.  I think this proposal isn't objectionable.  The copyright like would be more accurate, as silverhook said that we don't need a legally defined entity there, and we can get @eduarrrd's commit with just a minimal change.
