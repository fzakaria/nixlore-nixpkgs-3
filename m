From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd - dhclient interaction is broken
Date: Sat, 30 Mar 2013 14:05:20 +0000
Message-ID: <424.c15675032@nixpkgs.nixlore.dev>
In-Reply-To: <424@nixpkgs.nixlore.dev>
References: <424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424#issuecomment-15675032
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it should have: --varlib=/var/lib/wicd/ in the configurePhase. Could you test that @ierton?
