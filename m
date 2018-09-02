From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea: move meta to each package
Date: Sun, 02 Sep 2018 21:52:42 +0000
Message-ID: <45948.c417962349@nixpkgs.nixlore.dev>
In-Reply-To: <45948@nixpkgs.nixlore.dev>
References: <45948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45948#issuecomment-417962349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do the transition to define separate `version` attributes (in majority of cases at least), we could use position of that as a better approximation.  Hopefully that would be good enough in itself, so that we wouldn't need to enforce restrictions like this.  The separate `version` attributes seem generally liked, even without this as an argument.
