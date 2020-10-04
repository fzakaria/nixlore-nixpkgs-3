From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional meta-information conventions
Date: Sun, 04 Oct 2020 19:06:41 +0000
Message-ID: <57833.c703301065@nixpkgs.nixlore.dev>
In-Reply-To: <57833@nixpkgs.nixlore.dev>
References: <57833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57833#issuecomment-703301065
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be an attribute where NixOS configuration attributes that belong to a package can be specified.
This would be good because currently there is no way to create a relationship from a nixpkgs package to services that depend on it, or conversely to hint to users that using some packages may require enabling a service or changing system security configuration. Examples of these would be some of the `appname.enable` settings.
