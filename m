From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydot_ng: init at 1.0.0
Date: Thu, 31 Mar 2016 17:43:08 +0000
Message-ID: <14327.c204046362@nixpkgs.nixlore.dev>
In-Reply-To: <14327@nixpkgs.nixlore.dev>
References: <14327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14327#issuecomment-204046362
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed.

I needed to create an empty directory to get the tests to run (could also have patched to disable the test), but apparently preCheck wasn't being run so I included it in the checkPhase ... any ideas?
