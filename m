From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.4.2 -> 1.4.4
Date: Fri, 06 Sep 2019 12:36:11 +0000
Message-ID: <67648.c528837384@nixpkgs.nixlore.dev>
In-Reply-To: <67648@nixpkgs.nixlore.dev>
References: <67648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67648#issuecomment-528837384
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed the license change when updating a test system using the unstable channel.

How do we usually handle such a change to an unfree license? Should this be added to the release notes that nobody is surprised that systems without `nixpkgs.config.allowUnfree = true;` no longer build?
