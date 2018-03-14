From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 03:07:28 +0000
Message-ID: <36893.c372889926@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-372889926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning I fixed the certificate issue by an upcoming patch that uses system certificate trust from gnutls. This might fix https://github.com/NixOS/nixpkgs/issues/8247 for glib-networking. The derivation is weird, though – it uses `propagatedBuildInputs` and I do not see any reason why. Maybe @vcunat  will know.
