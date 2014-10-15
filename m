From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update firefox-bin to 33.0
Date: Wed, 15 Oct 2014 14:02:20 +0000
Message-ID: <4540.c59209545@nixpkgs.nixlore.dev>
In-Reply-To: <4540@nixpkgs.nixlore.dev>
References: <4540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4540#issuecomment-59209545
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we use sha1 hashes provided by Mozilla, so that downloading sources is no longer required to update the Nix expression.
