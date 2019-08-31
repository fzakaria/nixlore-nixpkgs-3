From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Sat, 31 Aug 2019 09:45:16 +0000
Message-ID: <34058.c526817057@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#issuecomment-526817057
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra We might just have a different definition of what _a lot of code_ (8 lines) means.

It's not absolutely necessary alright, but I talked to at least 5 people having this minor issue. As installing is one of the first things a user might do, and from a new user perspective `nixos-installer` automates so much already, I have a strong opinion that we should give the user a second chance to type their password correctly. As does any other installer.

Closing this for now, feel free to reopen when you've changed your mind. Please confirm if @rnhmjoj or I should open a separate PR for the shellcheck fixes. I'm gonne be on vacation for the next two weeks and won't respond.
