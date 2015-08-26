From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] reposurgeon: init at 3.28
Date: Wed, 26 Aug 2015 21:30:27 +0000
Message-ID: <9447.c135175776@nixpkgs.nixlore.dev>
In-Reply-To: <9447@nixpkgs.nixlore.dev>
References: <9447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9447#issuecomment-135175776
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Ok, [0912bdf](https://github.com/dfoxfranke/nixpkgs/commit/0912bdfa925e423106f487dcda0afa5673bb0c59) fixes the `/usr/bin/env` issue. Not sure what's up with the current Travis failure, where it appears to hang after everything's finished — looks like a transient issue on their end? WFM locally.
