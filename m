From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Sat, 27 Apr 2019 14:36:59 +0000
Message-ID: <59424.c487291197@nixpkgs.nixlore.dev>
In-Reply-To: <59424@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#issuecomment-487291197
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse `system-sendmail` looks nice - didn't know it so far.
I guess it makes sense to use it in journalwatch, too :-)

Maybe we want to change other places referencing `/run/wrappers/bin/sendmail` directly too? (in a followup PR)
