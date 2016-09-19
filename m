From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Convert generate-libreoffice-srcs from Bash to Python
Date: Mon, 19 Sep 2016 16:03:52 +0000
Message-ID: <18755.c248036604@nixpkgs.nixlore.dev>
In-Reply-To: <18755@nixpkgs.nixlore.dev>
References: <18755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18755#issuecomment-248036604
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a shebang, changed package `python36` -> `python3`, removed all usages of the new `**` dict splat operator.
