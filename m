From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 23:34:05 +0000
Message-ID: <45061.c413372634@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413372634
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @alpernebbi for the fix and @Ma27 for indulging all my requests :) LGTM now.

It looks like you may not have ofBorg permission for darwin (see trusted vs known users in the ofBorg repo).
@GrahamcOfBorg build python3Packages.git-annex-adapter
