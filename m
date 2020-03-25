From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Wed, 25 Mar 2020 17:40:33 +0000
Message-ID: <82929.c603984113@nixpkgs.nixlore.dev>
In-Reply-To: <82929@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#issuecomment-603984113
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a NixOS vm test which pokes both HTTP and SSH ports.

It'd be really nice if we could exercise the API a bit and actually run some commands through the ssh CLI, but other than setting `auth.type = "DEVELOPMENT_BECOME_ANY_ACCOUNT"` and clicking in the web interface, I couldn't find a way to programmatically set the admin API credentials and configure a ssh pubkey.
