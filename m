From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting -u in stdenv to catch invalid variables
Date: Sat, 30 Sep 2017 18:09:47 +0000
Message-ID: <29296.c333325970@nixpkgs.nixlore.dev>
In-Reply-To: <29296@nixpkgs.nixlore.dev>
References: <29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29296#issuecomment-333325970
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody that isn't me should take the lead on this :). Grep for `set +u` and remove them all, then see what happens!
