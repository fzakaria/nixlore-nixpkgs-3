From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Sat, 13 Oct 2018 15:23:25 +0000
Message-ID: <45994.c429550423@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-429550423
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelpj The [issue](https://gitlab.freedesktop.org/geoclue/geoclue/issues/76) seems to have been fixed, but I guess what's left to do is whitelisting redshift in `geoclue.conf`?
