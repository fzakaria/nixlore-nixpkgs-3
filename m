From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added concatMapStringsSep & concatImapStringsSep
Date: Tue, 22 Jul 2014 09:56:26 +0000
Message-ID: <3325.c49719234@nixpkgs.nixlore.dev>
In-Reply-To: <3325@nixpkgs.nixlore.dev>
References: <3325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3325#issuecomment-49719234
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need this? I mean, we could have a zillion functions like this (for different compositions of standard functions), but writing`concatStringsSep ":" (map f [ ... ])` isn't really much more verbose than `concatMapStringsSep ":" f [ ... ]`.
