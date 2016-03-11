From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add jo
Date: Fri, 11 Mar 2016 12:39:11 +0000
Message-ID: <13834.c195350318@nixpkgs.nixlore.dev>
In-Reply-To: <13834@nixpkgs.nixlore.dev>
References: <13834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13834#issuecomment-195350318
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I don't like this either. The output looks totally quirky and it introduces just another build description file with a different less flexible syntax (`.upstream` instead of nix—great). It further makes judging about expressions hard because I assume that all manual changes (like the redundant `buildInputs`) will be undone by the next auto update. I don't think that this is generally accepted either. I have first heard about it in this pr https://github.com/NixOS/nixpkgs/pull/13819.

@markus1189 I am curious why you have decided to use `update-walker`. How have you heard of it?
