From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Sun, 12 Nov 2017 12:32:37 +0000
Message-ID: <31392.c343733954@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343733954
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know… autoreconfHook is easier to grep and it stands out more. The other autotools hook is called updateAutotoolsGnuConfigScriptsHook.

It's unusual to have a hook in a build input, usually hooks are coupled with the tool that is hooked... However, I am fine with `autoreconfHook`.

> So we have reached an agreement :)

Indeed! :-)
