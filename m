From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Tue, 09 Jan 2018 10:19:55 +0000
Message-ID: <31410.c356241979@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-356241979
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to separate concerns and bump the versions of all cassandra packages currently in nixpkgs in a separate branch. As I didn't want to go through testing them manually I reconfigured the tests of this pull request. They all fail except for 3.1!

So how should we deal with this? Drop all packages except 3.1? Note that 2.1, 2.2 and 3.0 are still receiving bug fixes upstream.

Should the module be changed so it can only be used with Cassandra 3.1?

I don't have the time and energy to make the service-module cross-version compatible!
