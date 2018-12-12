From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace nscd caching with systemd-resolved
Date: Wed, 12 Dec 2018 14:21:16 +0000
Message-ID: <51911.c446603930@nixpkgs.nixlore.dev>
In-Reply-To: <51911@nixpkgs.nixlore.dev>
References: <51911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51911#issuecomment-446603930
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I basically agree - just want to add that there of course other nss modules providing hosts, passwd etc too, so a dive into the priorities there shouldn't hurt :-)
