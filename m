From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-web: use default Nixpkgs Django
Date: Fri, 10 Apr 2020 17:22:16 +0000
Message-ID: <84896.c612130990@nixpkgs.nixlore.dev>
In-Reply-To: <84896@nixpkgs.nixlore.dev>
References: <84896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84896#issuecomment-612130990
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW mine is running happily at https://spectrum-os.org/lists/archives with this PR.

I did have some trouble where it failed to migrate the database to the new Django version, but I think this was due to an unrelated issue that had resulted in me having a corrupted database in the first place. It would be nice for somebody to verify that the update works for them.
