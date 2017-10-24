From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot.nix: fallback to interactive password entry when no keyfile found
Date: Tue, 24 Oct 2017 01:28:26 +0000
Message-ID: <30416.c338843772@nixpkgs.nixlore.dev>
In-Reply-To: <30416@nixpkgs.nixlore.dev>
References: <30416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30416#issuecomment-338843772
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be good to name the option, so it is clear what it does. But I don't have a good idea sadly.

A few ideas, but they might be too verbose

- fallbackToPasswordIfKeyFileIsMissing (long, and doesn't have 'keyfile' at the start)
- passwordFallback (unclear that it only applies when keyfile is set)
- keyFileFallback (unclear what that means. E.g. is it another file?)
- keyFilePasswordFallback (Could be interpreted, that is is a string with the password)

I think I'd prefer the last one, if no one has a better idea.
