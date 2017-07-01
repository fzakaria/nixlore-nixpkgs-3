From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: init at 5.0
Date: Sat, 01 Jul 2017 21:15:18 +0000
Message-ID: <25235.c312455981@nixpkgs.nixlore.dev>
In-Reply-To: <25235@nixpkgs.nixlore.dev>
References: <25235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25235#issuecomment-312455981
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now also using `${stdenv.shell}` instead of hardcoded `/bin/sh`
