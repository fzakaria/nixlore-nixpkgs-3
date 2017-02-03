From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.Boogie: init at rev 5e42f0d
Date: Fri, 03 Feb 2017 07:31:08 +0000
Message-ID: <22400.c277182645@nixpkgs.nixlore.dev>
In-Reply-To: <22400@nixpkgs.nixlore.dev>
References: <22400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22400#issuecomment-277182645
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but `meta.platforms` should be a list of strings `(linux ++ darwin)`; not a list of list of strings.

I’m also wary of the `meta.license` attribute.
