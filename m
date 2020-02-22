From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: 0.12.17 -> 1.0.3 (20.03 Backport)
Date: Sat, 22 Feb 2020 23:50:28 +0000
Message-ID: <80826.c590009931@nixpkgs.nixlore.dev>
In-Reply-To: <80826@nixpkgs.nixlore.dev>
References: <80826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80826#issuecomment-590009931
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see from the nix-review on the other pr that this package is no longer referenced for building `pyproject` python packages, so this package will only be important if someone "imports" poetry
