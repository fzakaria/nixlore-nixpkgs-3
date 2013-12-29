From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cacert` package does not provide the CAcert root certificate
Date: Sun, 29 Dec 2013 23:33:53 +0000
Message-ID: <1429.c31328284@nixpkgs.nixlore.dev>
In-Reply-To: <1429@nixpkgs.nixlore.dev>
References: <1429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1429#issuecomment-31328284
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree here - the package name is quite confusing. 

It's also a bit intransparent - I'd like to see a list of included certificates somewhere & read how the list is generated (it's downloaded via http from nixos.org, should we can use https?).

 Maybe a list of the certificates for the current system could be auto-generated and added to the manual?
