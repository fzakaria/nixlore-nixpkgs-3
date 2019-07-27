From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sat, 27 Jul 2019 20:25:07 +0000
Message-ID: <65354.c515711177@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-515711177
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Could you try to run it under `strace` and find out what file or library it's trying to open? There are several other ways it can attempt to load things from the environment. :slightly_frowning_face:
