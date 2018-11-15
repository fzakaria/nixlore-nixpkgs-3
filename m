From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client and nextcloud-client prompt for password despite that the keyring is unlocked
Date: Thu, 15 Nov 2018 22:43:24 +0000
Message-ID: <38266.c439217326@nixpkgs.nixlore.dev>
In-Reply-To: <38266@nixpkgs.nixlore.dev>
References: <38266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38266#issuecomment-439217326
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Nextcloud and keyrings](https://discourse.nixos.org/t/nextcloud-and-keyrings/1339) topic seems related to this. The owncloud-client doesn't seem to have the wrapping around libgnome-keyring, though, so I don't know if anything like this is possible for it.
