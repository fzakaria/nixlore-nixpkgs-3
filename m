From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Script to convert a single user nix installation to a multi user one
Date: Sat, 11 Jun 2016 19:11:09 +0000
Message-ID: <16142.c225387876@nixpkgs.nixlore.dev>
In-Reply-To: <16142@nixpkgs.nixlore.dev>
References: <16142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16142#issuecomment-225387876
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks really useful! It might make sense to bring it up in the "Nix" repository as well as some parts of that script could be subject to change. You should read through NixOS/nix#929 which documents a similar process but AFAICT no-one has put it in an easy to use script like this. You may want to open up a PR and put it in NixOS/nix/scripts folder and update the docs to more reflect what you have in the Gist.
