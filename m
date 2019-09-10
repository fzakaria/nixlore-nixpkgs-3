From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: set less as default pager
Date: Tue, 10 Sep 2019 18:34:04 +0000
Message-ID: <68401.c530065057@nixpkgs.nixlore.dev>
In-Reply-To: <68401@nixpkgs.nixlore.dev>
References: <68401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68401#issuecomment-530065057
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cat when PAGER is unset:

http://git.savannah.nongnu.org/cgit/man-db.git/tree/src/man.c#n4136
