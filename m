From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Tue, 08 May 2018 00:21:15 +0000
Message-ID: <39507.c387245755@nixpkgs.nixlore.dev>
In-Reply-To: <39507@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#issuecomment-387245755
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: If we add this to 18.03, it might be a good idea to also merge #39526 as well, because it allows to query the individual paths to the DH params files. This change here however would need to be adjusted to not only use the right path but also not set a bit size.
