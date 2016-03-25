From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Systemd: Allow specifying external generators
Date: Fri, 25 Mar 2016 11:54:33 +0000
Message-ID: <14178.c201248471@nixpkgs.nixlore.dev>
In-Reply-To: <14178@nixpkgs.nixlore.dev>
References: <14178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14178#issuecomment-201248471
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a new implementation to generate `/etc/systemd/system-generators`. This version simply generates a derivation full of symlinks and uses it as the source for the directory, just as in your suggestion.
