From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useACMEHost does not add subdomain as valid to SSL certificate
Date: Thu, 17 May 2018 17:13:43 +0000
Message-ID: <40593.c389941567@nixpkgs.nixlore.dev>
In-Reply-To: <40593@nixpkgs.nixlore.dev>
References: <40593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40593#issuecomment-389941567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`useACMEHost` is supposed to be used with certificates created using `security.acme.certs`, see the [original commit](https://github.com/NixOS/nixpkgs/commit/41d252d7a4be12db7cec5a47468cee1024525eca). If I recall correctly, it was not possible to add the subdomains automatically due to the way the option is structured.
