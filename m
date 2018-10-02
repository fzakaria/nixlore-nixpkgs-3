From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Tue, 02 Oct 2018 05:43:16 +0000
Message-ID: <47059.c426155619@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-426155619
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andyholmes Interesting, thanks for the update.

@jtojnar I've squashed all the changes together that we have so far (since it's only one package (so far) so one commit is fine) but also updated to https://github.com/andyholmes/gnome-shell-extension-gsconnect/commit/b66d978776b884fbb3c1586b3cb9832d1586caf1 (latest master) to test if that fixes the encountered bug.

I've also rebased on master since that was a fair bit ahead :)
