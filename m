From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Ask for admin privileges
Date: Tue, 12 Mar 2019 22:26:48 +0000
Message-ID: <55802.c472205340@nixpkgs.nixlore.dev>
In-Reply-To: <55802@nixpkgs.nixlore.dev>
References: <55802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55802#issuecomment-472205340
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prompting the user for the sudo password at the beginning can save time. Think of how installing Windows would (at least used) take a while due to blocking dialogs showing up while the user is off doing another task (since the install takes a while).

On the other hand, the user may want to run as superuser only what's necessary, for security reasons. I  don't know if this is a legitimate concern once the entire the nixos-rebuild process is taken into account.
