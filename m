From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't force-break SSL applications in shells
Date: Fri, 20 May 2016 11:08:57 +0000
Message-ID: <15571.c220578786@nixpkgs.nixlore.dev>
In-Reply-To: <15571@nixpkgs.nixlore.dev>
References: <15571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15571#issuecomment-220578786
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does the generic builder set that value of `$SSL_CERT_FILE` _at all_? What is wrong with letting `curl` and friends use the built-in default cert file?
