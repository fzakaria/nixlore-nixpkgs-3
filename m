From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardize multi-versioning suffix pattern in all-packages.nix
Date: Fri, 26 Aug 2016 14:35:02 +0000
Message-ID: <17625.c242752673@nixpkgs.nixlore.dev>
In-Reply-To: <17625@nixpkgs.nixlore.dev>
References: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625#issuecomment-242752673
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if we should use python3_3 or python_3_3 (probably the former to be consistent with the python3 attribute).

_python3_ should not be a separate attribute. Instead, if multiple python versions can be chosen, they shall be stored in a set (dict, list, etc.) which can be used to determine the requested python version(s).
