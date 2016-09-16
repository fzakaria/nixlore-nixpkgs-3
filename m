From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse: 2.9.5 -> 2.9.7
Date: Fri, 16 Sep 2016 21:57:22 +0000
Message-ID: <18598.c247718551@nixpkgs.nixlore.dev>
In-Reply-To: <18598@nixpkgs.nixlore.dev>
References: <18598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18598#issuecomment-247718551
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @7c6f434c. That `http` URL redirects to `https`. I tried to set `SSL_CERT_FILE` in the `fetchdarcs` module because a hint in that error message says `Problem with the SSL CA cert (path? access rights?)`.
