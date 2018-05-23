From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Wed, 23 May 2018 20:27:03 +0000
Message-ID: <41000.c391485043@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-391485043
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are plans to remove all of the "fetchurl" stuff and replace it with ```builtins.fetchurl```. Not sure if ```builtins.fetchurl``` obeys the netrc stuff though.

Anyway, I think you can set ```NIX_CURL_FLAGS``` to get this behavior. Especially see ```--netrc-file``` option.
