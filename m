From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Tue, 30 May 2017 12:35:13 +0000
Message-ID: <26214.c304864328@nixpkgs.nixlore.dev>
In-Reply-To: <26214@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#issuecomment-304864328
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good idea. I could not start the google-accounts-daemon is mutableUsers = false. In that case the nixos configuration would be provisioned through the metadata startup-script and would have to contain the SSH keys.

What do you mean with 'through the metadata startup-script'? I am mostly interested in if this is backwards compatible with nixops.
