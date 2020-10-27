From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Tue, 27 Oct 2020 04:51:17 +0000
Message-ID: <41000.c716979345@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-716979345
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> env NIX_CURL_FLAGS=--netrc-file=/Users/my-name/.netrc

Is there any way to do this in `configuration.nix` so that I don't have to add the option each time I run `nixos-rebuid`?
