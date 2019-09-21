From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: switch default 9.6 -> 11
Date: Sat, 21 Sep 2019 19:38:58 +0000
Message-ID: <69194.r291477884@nixpkgs.nixlore.dev>
In-Reply-To: <69194@nixpkgs.nixlore.dev>
References: <69194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69194#pullrequestreview-291477884
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Since PostgreSQL 9.6 is only supported until 2020-02-13 which is in our support time frame for 19.09, I welcome this change. Provided we can test the relevant services in time of course.~~

~~Even we don't remove PostgreSQL 9.6 now, we will at least mark it as insecure in February 2020. Since PostgreSQL upgrades require manual work, we shouldn't force this unnecessarily on our users after the release of a stable version.~~

Sorry, I was looking at the wrong version. For 20.03 of course!
