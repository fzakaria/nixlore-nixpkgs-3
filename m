From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: db is broken on darwin on staging
Date: Tue, 13 Sep 2016 05:02:30 +0000
Message-ID: <18549.c246574667@nixpkgs.nixlore.dev>
In-Reply-To: <18549@nixpkgs.nixlore.dev>
References: <18549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18549#issuecomment-246574667
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the Oracle thread you linked in the other thread, this may be a C++11 issue. It might be possible to force clang to use an earlier libstdc++. I'll start there. Probably won't have time to look at this for another day, though.
