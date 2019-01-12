From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: 5.7.1 -> 5.7.2
Date: Sat, 12 Jan 2019 14:48:12 +0000
Message-ID: <53183.c453753165@nixpkgs.nixlore.dev>
In-Reply-To: <53183@nixpkgs.nixlore.dev>
References: <53183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53183#issuecomment-453753165
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @basvandijk the `strongswan-swanctl` test fails. Probably needs updated options or something: https://wiki.strongswan.org/versions/72

Perhaps due to this:
>    Directories for credentials loaded by swanctl are now accessed relative to the loaded
>    swanctl.conf file, in particular, when loading it from a custom location via --file argument.
>    The base directory, which is used if no custom location for swanctl.conf is specified, is now
>    also configurable at runtime via SWANCTL_DIR environment variable.
