From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Tue, 09 Jan 2018 14:35:46 +0000
Message-ID: <5227.c356301036@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-356301036
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Separately, I've discovered some issues with quoting.

You might want to run [shellcheck](https://github.com/koalaman/shellcheck) on the script, maybe it outputs the reasons for the quoting problem.
