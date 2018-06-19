From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: fix build for !enableGnome2
Date: Tue, 19 Jun 2018 19:14:37 +0000
Message-ID: <42187.c398512956@nixpkgs.nixlore.dev>
In-Reply-To: <42187@nixpkgs.nixlore.dev>
References: <42187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42187#issuecomment-398512956
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't understand what the `rebuild-*` tags meant before. Should this PR go through staging as well?

It's kind of unfortunate to rebuild everything since this change shouldn't make any difference whatsoever for any packages that were building successfully before, but so it goes, I guess...
