From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package and module for Rundeck
Date: Mon, 25 Jan 2016 11:05:54 +0000
Message-ID: <12544.c174472770@nixpkgs.nixlore.dev>
In-Reply-To: <12544@nixpkgs.nixlore.dev>
References: <12544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12544#issuecomment-174472770
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I don't have any experience with rundeck, but the documentation suggests that it doesn't make sense to have the jar available if the service is running.

In the docs, there are some CLI tools mentioned, but I wasn't able to find out where to get them: http://rundeck.org/docs/man1/index.html

Maybe they should be available?
