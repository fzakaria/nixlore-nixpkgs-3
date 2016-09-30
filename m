From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logToJournal breaks when journald is stopped and started
Date: Fri, 30 Sep 2016 13:38:51 +0000
Message-ID: <16096.c250746470@nixpkgs.nixlore.dev>
In-Reply-To: <16096@nixpkgs.nixlore.dev>
References: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096#issuecomment-250746470
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`logToJournal` is hardly special in this regard. All services that log to stdout/stderr break if you restart the journal.
