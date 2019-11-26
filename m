From: "alf" <alf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Tue, 26 Nov 2019 12:39:42 +0000
Message-ID: <61867.c558610614@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-558610614
X-GitHub-Login: alf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got around this by setting enableX11 to false, since I don't need this functionality.
