From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutt lacking useful default configuration for S/MIME and GnuPG
Date: Fri, 03 Nov 2017 19:53:06 +0000
Message-ID: <31102.c341809503@nixpkgs.nixlore.dev>
In-Reply-To: <31102@nixpkgs.nixlore.dev>
References: <31102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31102#issuecomment-341809503
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see: it's smime.rc not gpg.rc. So the former is not safe to load but the latter is ok.
