From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates before branch-off
Date: Thu, 07 Mar 2019 03:27:26 +0000
Message-ID: <55757.c470370209@nixpkgs.nixlore.dev>
In-Reply-To: <55757@nixpkgs.nixlore.dev>
References: <55757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55757#issuecomment-470370209
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [`python: azure-mgmt-compute: 0.20.1 -> 4.4.0` bump](https://github.com/NixOS/nixpkgs/commit/7f80b2fda5637b0a95cef05564278bcdddfc12f6) also broke nixops.

`azure-mgmt-compute` doesn't build anymore at all, but there's a [PR](https://github.com/NixOS/nixpkgs/pull/52550#issuecomment-469006544) for that.

@FRidh? If you don't want to rebase #52550, you can always just pin the older version.
