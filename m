From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: Fix consistency check
Date: Mon, 18 Nov 2019 14:54:15 +0000
Message-ID: <73577.c555049799@nixpkgs.nixlore.dev>
In-Reply-To: <73577@nixpkgs.nixlore.dev>
References: <73577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73577#issuecomment-555049799
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, the remaining files are all shell or php scripts with a shebang that is patched from `/bin/sh` or whatever to the correct nixos paths, that explains all the other files.
