From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qupzilla: init at 2.1.2
Date: Sun, 17 Sep 2017 05:42:12 +0000
Message-ID: <29488.c330022830@nixpkgs.nixlore.dev>
In-Reply-To: <29488@nixpkgs.nixlore.dev>
References: <29488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29488#issuecomment-330022830
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QupZilla has been "adopted" as a KDE project and renamed to "Falkon". I have a WIP commit here that hasn't been merged yet: https://github.com/peterhoeg/nixpkgs/commit/f8409416892e9a09d1390171a8216ba40b60273e

I think we should merge qupzilla under the new name as that's where it's heading anyway.

Do you feel like adopting my wip bits and merging that with your work?

Note the use of ```FALKON_PREFIX``` instead of using ```sed``` which is cleaner and easier to maintain.
