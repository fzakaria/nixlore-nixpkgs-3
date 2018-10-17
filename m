From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Monero for upcoming hard fork (backports #48301)
Date: Wed, 17 Oct 2018 17:56:16 +0000
Message-ID: <48636.c430726745@nixpkgs.nixlore.dev>
In-Reply-To: <48636@nixpkgs.nixlore.dev>
References: <48636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48636#issuecomment-430726745
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

monero needs fetchgit because some dep is in a submodule IIRC. here it's using fetchFromGithub.
