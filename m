From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman packaging impurities
Date: Wed, 29 Apr 2020 07:11:41 +0000
Message-ID: <86245.c621029013@nixpkgs.nixlore.dev>
In-Reply-To: <86245@nixpkgs.nixlore.dev>
References: <86245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86245#issuecomment-621029013
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the issue here. We could also discuss if it generally would make sense to have a build-time config feature for podman. Having strong defaults without configuration could be achieved that way for NixOS, too.
