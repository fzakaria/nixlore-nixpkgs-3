From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add a user to the sudoers
Date: Fri, 07 Oct 2016 01:22:07 +0000
Message-ID: <19283.c252131391@nixpkgs.nixlore.dev>
In-Reply-To: <19283@nixpkgs.nixlore.dev>
References: <19283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19283#issuecomment-252131391
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have an example of adding a user to sudoers here: https://nixos.org/nixos/manual/#sec-user-management see that their extraGroups includes "wheel".
