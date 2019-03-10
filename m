From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running heavy tests that want servers in checkPhase
Date: Sun, 10 Mar 2019 17:50:12 +0000
Message-ID: <57250.c471327910@nixpkgs.nixlore.dev>
In-Reply-To: <57250@nixpkgs.nixlore.dev>
References: <57250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57250#issuecomment-471327910
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for starters, for the PostgreSQL stuff I ended up just running the server normally, incidentally using ephemeralpg.

Edit: on a quick peek, mysql does something similar. I imagine the thought of immediately reaching for containers came up because the servers needed weren't the software under test.
