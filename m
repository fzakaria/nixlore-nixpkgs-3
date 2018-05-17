From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useACMEHost does not add subdomain as valid to SSL certificate
Date: Thu, 17 May 2018 20:23:29 +0000
Message-ID: <40593.c389998574@nixpkgs.nixlore.dev>
In-Reply-To: <40593@nixpkgs.nixlore.dev>
References: <40593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40593#issuecomment-389998574
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`security.acme.certs` is good enough for me. I updated the docs to make it a little clearer.
