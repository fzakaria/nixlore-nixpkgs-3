From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Sun, 14 Oct 2018 11:56:44 +0000
Message-ID: <45994.c429620351@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-429620351
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric there is no upstream release with the relevant commit yet. And yes, we would need to update the config file, ideally with something like https://github.com/NixOS/nixpkgs/pull/45306. Then we can get rid of most of https://github.com/NixOS/nixpkgs/pull/44820.

@rvolosatovs what DE are you using? You should get a notification asking you to give permission for redshift to access the location. Hopefully we'll be able to ditch this once upstream make an new release.
