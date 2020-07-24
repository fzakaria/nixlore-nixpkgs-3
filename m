From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/bin/sh` & `/run/current-system/sw/bin/sh` is symlinked to a shell with bash-isms
Date: Fri, 24 Jul 2020 15:39:17 +0000
Message-ID: <74627.c663600500@nixpkgs.nixlore.dev>
In-Reply-To: <74627@nixpkgs.nixlore.dev>
References: <74627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74627#issuecomment-663600500
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know where is the symlinking of /bin/sh happening in NixOS? I couldn't find it anywhere in the sources.
I'd like to switch to dash as default and try to identify and solve portability problems in scripts.
