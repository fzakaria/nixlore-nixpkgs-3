From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS builds failing
Date: Wed, 30 Dec 2015 10:25:27 +0000
Message-ID: <12030.c167973933@nixpkgs.nixlore.dev>
In-Reply-To: <12030@nixpkgs.nixlore.dev>
References: <12030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12030#issuecomment-167973933
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boothead, ghcjs depends on outdated versions of its build inputs which we no longer have (in the default package set). I suppose the proper way to fix this is to report the issue upstream so that they remedy the problem in the ghcjs repository. Then we can update to a more recent version.
