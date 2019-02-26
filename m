From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops: make overrides build instead of failing with 'nixops-_version_-py2-none-any.whl is not a valid wheel filename'
Date: Tue, 26 Feb 2019 04:22:41 +0000
Message-ID: <41472.c467289394@nixpkgs.nixlore.dev>
In-Reply-To: <41472@nixpkgs.nixlore.dev>
References: <41472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41472#issuecomment-467289394
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should merge this as-is. The generic.nix used to contain common paths, I don't see how this change improve things (refactoring wise).
