From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Wed, 15 May 2019 01:33:48 +0000
Message-ID: <56411.c492470412@nixpkgs.nixlore.dev>
In-Reply-To: <56411@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#issuecomment-492470412
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly unsure if having mounts be a list of attrsets is the right move… it's tempting to mirror the NixOS `fileSystems` option.
