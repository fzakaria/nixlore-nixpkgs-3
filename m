From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Wed, 29 Apr 2020 22:00:30 +0000
Message-ID: <85823.c621488094@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-621488094
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a case where you are on NixOS in a pure nix-shell where you want a UTF-8 locale but LOCALE_ARCHIVE is not set. For that you need (3) to be searched. See also https://github.com/NixOS/nixpkgs/pull/61202.
