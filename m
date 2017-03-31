From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OCaml Compiler Versions
Date: Fri, 31 Mar 2017 22:25:57 +0000
Message-ID: <18819.c290846503@nixpkgs.nixlore.dev>
In-Reply-To: <18819@nixpkgs.nixlore.dev>
References: <18819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18819#issuecomment-290846503
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Going through my backlog of open issues)

* As Florent said, we switched to 4.02 as our default
* Packages seem to be being migrated to `ppx` opportunistically, as long as `nox-review` and friends indicate no breakage

As a result, the really awkward package splitting I was complaining about seems to be resolved, and I'm closing the issue.
