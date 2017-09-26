From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add pgadmin4
Date: Tue, 26 Sep 2017 11:18:36 +0000
Message-ID: <29770.c332167076@nixpkgs.nixlore.dev>
In-Reply-To: <29770@nixpkgs.nixlore.dev>
References: <29770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29770#issuecomment-332167076
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to integrate pgadmin4 as an [AppBundle](https://git.postgresql.org/gitweb/?p=pgadmin4.git;a=blob;f=pkg/mac/build.sh;h=870216587172d4c2e74b39d865e3c8c9dd1b2095;hb=HEAD) which needs to build the qt-based runtime and in turn all the qt-standalone app features for building app-bundles on mac.

My intention was to have something like pgadmin.app like in the pgadmin3 days.
