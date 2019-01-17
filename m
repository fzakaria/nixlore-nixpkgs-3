From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktops: deduplicate removePackagesByName
Date: Thu, 17 Jan 2019 11:07:16 +0000
Message-ID: <54124.c455133544@nixpkgs.nixlore.dev>
In-Reply-To: <54124@nixpkgs.nixlore.dev>
References: <54124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54124#issuecomment-455133544
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that possible without defining a new option?

Uhm, that's a good point, that would be a bit ugly. Hmm, I guess this could work for now, though getting into a lib would be optimal.
