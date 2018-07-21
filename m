From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of composableDerivation
Date: Sat, 21 Jul 2018 18:31:50 +0000
Message-ID: <18763.c406814908@nixpkgs.nixlore.dev>
In-Reply-To: <18763@nixpkgs.nixlore.dev>
References: <18763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18763#issuecomment-406814908
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I don’t know how extensively this is used. But in the future I’d like to have some standardized procedure for removing things from lib and elsewhere. How about a warning inserted into the to-be removed function for 1 stable release before the removal in the next one? Maybe it doesn’t have to apply here but in the future any significant change to either lib, stdenv, or similar should probably go through a deprecation cycle. I don’t think we’re quite there yet because things change quickly hut this is something that would provide a more obvious warningn.
