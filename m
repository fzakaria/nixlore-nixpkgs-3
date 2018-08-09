From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift, localtime can't talk to geoclue
Date: Thu, 09 Aug 2018 13:04:02 +0000
Message-ID: <44725.c411749973@nixpkgs.nixlore.dev>
In-Reply-To: <44725@nixpkgs.nixlore.dev>
References: <44725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44725#issuecomment-411749973
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build the new version with the docs disabled, but it doesn't seem to change anything. 

For localtime, I don't believe the issue is the permissions one, but perhaps rather that they've started requiring an "agent" that we don't have (https://gitlab.freedesktop.org/geoclue/geoclue/commit/c0d987984fd709b4c1cf3cfdab08f813c7b119ee, perhaps?). It gives the corresponding error message that's in that commit.

I have no idea what's wrong with redshift, it could be a similar thing?
