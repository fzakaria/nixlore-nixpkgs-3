From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to override libxml2 and libxslt with pythonSupport = false
Date: Mon, 11 Nov 2019 16:17:24 +0000
Message-ID: <73102.c552510105@nixpkgs.nixlore.dev>
In-Reply-To: <73102@nixpkgs.nixlore.dev>
References: <73102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73102#issuecomment-552510105
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we default to `pythonSupport = false` as before, and only enable it in pythonPackages?
