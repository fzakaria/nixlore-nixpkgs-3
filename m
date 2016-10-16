From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite3: 3.14.1 -> 3.15.0
Date: Sun, 16 Oct 2016 21:20:06 +0000
Message-ID: <19606.c254075805@nixpkgs.nixlore.dev>
In-Reply-To: <19606@nixpkgs.nixlore.dev>
References: <19606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19606#issuecomment-254075805
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a bonus, I enabled FTS5 which seems like an awesome full-text search extension. See it in use at http://charlesleifer.com/blog/using-the-sqlite-json1-and-fts5-extensions-with-python/#fts5-with-python

On OS X, this grows the closure by 200KB.
