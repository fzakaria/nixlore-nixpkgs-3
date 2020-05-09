From: "AndreaCorallo" <AndreaCorallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Sat, 09 May 2020 19:40:49 +0000
Message-ID: <87400.c626225895@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-626225895
X-GitHub-Login: AndreaCorallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @AndreaCorallo, do you have an opinion on items (1) and (2)? 

I believe should be possible to AOT compile all packages. 

`batch-native-compile` should help you with that and if it does not we have to consider it a bug.

For (2) I think you already got an option.
