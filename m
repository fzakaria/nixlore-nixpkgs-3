From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages/pontarius-xmpp: dontCheck
Date: Sat, 17 Sep 2016 18:04:55 +0000
Message-ID: <18701.c247794383@nixpkgs.nixlore.dev>
In-Reply-To: <18701@nixpkgs.nixlore.dev>
References: <18701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18701#issuecomment-247794383
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to amend this commit to remove the `hasktags` override. That change would break the  build; we cannot merge it as is.
