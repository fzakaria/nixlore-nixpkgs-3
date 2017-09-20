From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Provide a way for full `set -x` debugging
Date: Wed, 20 Sep 2017 01:09:58 +0000
Message-ID: <29580.c330716243@nixpkgs.nixlore.dev>
In-Reply-To: <29580@nixpkgs.nixlore.dev>
References: <29580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29580#issuecomment-330716243
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could use a set of flags, but seeing that this is a mass-rebuild no matter what, I don't mind changing all the use-sites: it makes things clearer for the reader.
