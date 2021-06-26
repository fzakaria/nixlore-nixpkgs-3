From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Sat, 26 Jun 2021 05:00:02 +0000
Message-ID: <41000.c868948385@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-868948385
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent a bunch of time banging my head against why `NIX_CURL_FLAGS` has no effect with `fetchzip` in Nix 2.4. It would be great to somehow warn users that it's effectively a no-op now and that the netrc file is the only option.
