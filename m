From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipenv: add back wrapper
Date: Wed, 23 Oct 2019 09:32:17 +0000
Message-ID: <71778.c545357100@nixpkgs.nixlore.dev>
In-Reply-To: <71778@nixpkgs.nixlore.dev>
References: <71778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71778#issuecomment-545357100
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me guess, you are using `nix-shell`?

No. I'm installing `pipenv` in my system configuration.

To repeat you can try this `Pipfile`:
```
[[source]]
name = "pypi"
url = "https://pypi.org/simple"
verify_ssl = true

[packages]
spacy = "~=2.1"

[requires]
python_version = "3.7"
```

One without any dependencies works fine.
