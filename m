From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Linode
Date: Tue, 06 Dec 2016 00:41:12 +0000
Message-ID: <13177.c265025603@nixpkgs.nixlore.dev>
In-Reply-To: <13177@nixpkgs.nixlore.dev>
References: <13177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13177#issuecomment-265025603
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So its been a while, but I am still working on this but I am just trying to get NixOS in a state that will run nicely on Linode. #19379 was was accepted into nixpkgs, but I would need it to be in a release in order to use this for a guide.

Using the current guide and partitioning your Linode's disk leaves you with a fairly crippled installation. You won't ever be able to resize your filesystem, reset your password, or use Linode's backup services.

Is there a "proper" way to get things merged from unstable into a release? Looking at the manual it seems like the only way to get something into a release is to wait for the next release to come around.
