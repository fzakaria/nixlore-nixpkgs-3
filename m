From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Thu, 25 Aug 2016 17:57:30 +0000
Message-ID: <17886.c242482703@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-242482703
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor The set is for the `-DKEY=value` options, I don't think it makes sense to duplicate such an option, as the second one will just overwrite the first one IIRC.

FWIW, I find the `{ KEY = "value"; }` version much more readable than the `-DKEY=value` one, and it's also more robust against spaces in the arguments.  :+1: from me.
