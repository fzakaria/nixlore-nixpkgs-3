From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.3.1 -> 1.4.1
Date: Tue, 11 Sep 2018 05:12:08 +0000
Message-ID: <46237.c420149039@nixpkgs.nixlore.dev>
In-Reply-To: <46237@nixpkgs.nixlore.dev>
References: <46237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46237#issuecomment-420149039
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think LibreOffice has been updated since, though. I wonder if there is a reasonable way to mark `mdds` as a package that could be checked by building LibreOffice. On the other hand, things like that would probably complicate update logic too much, as LibreOffice builds are large enough to need running a single build for all the LO-only dependencies…
