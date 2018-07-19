From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Thu, 19 Jul 2018 13:44:05 +0000
Message-ID: <43735.c406280932@nixpkgs.nixlore.dev>
In-Reply-To: <43735@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#issuecomment-406280932
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, if we want to adjust existing packages, a better/cleaner way would be to set `ipkgName` to `name` by default, seems this is the case in most packages, and adjust those that deviate from this. This way there won't be issues later if further `.ipkg` files are added later in the repository.
