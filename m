From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: build without the appliance
Date: Wed, 27 Feb 2019 06:38:19 +0000
Message-ID: <56448.c467742698@nixpkgs.nixlore.dev>
In-Reply-To: <56448@nixpkgs.nixlore.dev>
References: <56448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56448#issuecomment-467742698
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr Vagrant depends on it and fails to build on current unstable and presumably 19.03 as well. See #55656.
