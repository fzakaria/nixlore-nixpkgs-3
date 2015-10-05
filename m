From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FMOD libraries source unavailable
Date: Mon, 05 Oct 2015 13:09:17 +0000
Message-ID: <10213.c145522713@nixpkgs.nixlore.dev>
In-Reply-To: <10213@nixpkgs.nixlore.dev>
References: <10213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10213#issuecomment-145522713
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so we can either:
-delete the package and the ones that depend on them (which would be only gzdoom afaik)
-host the source our self (and ignore their copyright?)
-or mark it as broken so it won't build anymore.

@thoughtpolice because he seems to be the current maintainer of fmod
