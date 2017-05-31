From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 31 May 2017 20:43:59 +0000
Message-ID: <8247.c305311564@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-305311564
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin My bad, i looked at the master source code. A new commit (https://gitlab.com/gnutls/gnutls/commit/c0eb46d3463cd21b3f822ac377ff37f067f66b8d) added the feature a month ago. Building from master, it should work correctly, I think.

Now you tell me, what is the sensible thing to do with gnutls on macos, get default from Keychain (as per gnutls vanilla), or from NIX_SSL_CERT_FILE ? This topic is filled with not so easy questions like this.
