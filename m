From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elmPackages.elm 0.18.0 fails to build
Date: Mon, 20 Feb 2017 15:01:04 +0000
Message-ID: <22932.c281101104@nixpkgs.nixlore.dev>
In-Reply-To: <22932@nixpkgs.nixlore.dev>
References: <22932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22932#issuecomment-281101104
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the issue is that upstream does not want to switch to GHC 8, can't we pin the version of GHC for this particular package?
By the way, I am not sure I understand why the Elm compiler isn't a toplevel package. If it had been, the failure would have been discovered much earlier, right?
