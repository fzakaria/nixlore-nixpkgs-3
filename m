From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest: do not store .pytest_cache in $out
Date: Thu, 10 May 2018 10:04:58 +0000
Message-ID: <40273.c388011077@nixpkgs.nixlore.dev>
In-Reply-To: <40273@nixpkgs.nixlore.dev>
References: <40273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40273#issuecomment-388011077
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from https://github.com/NixOS/nixpkgs/issues/40259#issuecomment-388009783:

> Just adding for searchability/reference: et_xmlfile still includes this, and pytest could alternatively be called like py.test -p no:cacheprovider $out if we don't want this cache dir created at all.
