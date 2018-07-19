From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix version is not compatible cross linux os
Date: Thu, 19 Jul 2018 09:00:35 +0000
Message-ID: <43798.c406206763@nixpkgs.nixlore.dev>
In-Reply-To: <43798@nixpkgs.nixlore.dev>
References: <43798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43798#issuecomment-406206763
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try unsetting any `LD_LIBRARY_PATH` or `LD_PRELOAD` environment variables.
