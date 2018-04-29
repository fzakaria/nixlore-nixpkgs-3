From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Sun, 29 Apr 2018 20:06:01 +0000
Message-ID: <39507.c385277656@nixpkgs.nixlore.dev>
In-Reply-To: <39507@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#issuecomment-385277656
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the folder /var/lib/dhparams/ does not exist, I think this fails. The patch should probably include a:

mkdir -p /var/lib/dhparams
