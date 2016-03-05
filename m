From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Sat, 05 Mar 2016 12:49:31 +0000
Message-ID: <13653.c192638924@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-192638924
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take that up on the mailing list.

The issue is, though, that if JAVA_HOME isn't set then a lot of Java applications just won't work... And every other distribution does set the variable by default, so we should too.

I'm not sure how to deal with upgrades. Possibly it'll need another symlink in /run. Anyway, mailing list...
