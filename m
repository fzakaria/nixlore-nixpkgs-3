From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl from bootstrap-tools can't resolve
Date: Mon, 15 Dec 2014 02:12:23 +0000
Message-ID: <5337.c66941885@nixpkgs.nixlore.dev>
In-Reply-To: <5337@nixpkgs.nixlore.dev>
References: <5337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5337#issuecomment-66941885
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently i can't even rebuild bootstrap-tools without monkeypatching fetchurl with static path to working curl.
