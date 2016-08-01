From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Mon, 01 Aug 2016 12:42:40 +0000
Message-ID: <13587.c236569965@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-236569965
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't written module tests by now and don't know what you have in mind.

I haven’t either. :)
What I want are some automatic VM tests that check if the service works from a very high level. As in checking the actual output of a test website, by posting a comment and then grepping the site output for the content of that comment. That way the maintainer is immediately notified if the service breaks.

> Do you think you find some time in the near future?

This Saturday/Sunday at the earliest.

The merge conflicts are only because the gid/pid needs to be adjusted btw.
