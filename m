From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: support poetry as a build system
Date: Mon, 28 Oct 2019 12:50:23 +0000
Message-ID: <72103.c546931168@nixpkgs.nixlore.dev>
In-Reply-To: <72103@nixpkgs.nixlore.dev>
References: <72103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72103#issuecomment-546931168
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually already supported, all you need to do is to add `format = "pyproject";` and add `poetry` as a build input to the derivation.
