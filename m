From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to override "disabled" attribute with overridePythonAttrs
Date: Tue, 03 Nov 2020 13:33:56 +0000
Message-ID: <48663.c721118066@nixpkgs.nixlore.dev>
In-Reply-To: <48663@nixpkgs.nixlore.dev>
References: <48663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48663#issuecomment-721118066
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should add a `meta.disabledBecause` to `stdenv` which is a string, or perhaps even a list of string. Usages such as Python's `disabled` could be replaced with that.
