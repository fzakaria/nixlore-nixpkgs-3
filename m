From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: fix patches
Date: Sun, 19 Mar 2017 13:45:20 +0000
Message-ID: <24036.c287617705@nixpkgs.nixlore.dev>
In-Reply-To: <24036@nixpkgs.nixlore.dev>
References: <24036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24036#issuecomment-287617705
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I did not know that nested lists were allowed. Yet you should have applied my change to `readPathsFromFile` as well, since `builtins.map (lib.removeSuffix "\n")` in the current implementation does not make sense.
