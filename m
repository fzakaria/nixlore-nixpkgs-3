From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 09:15:18 +0000
Message-ID: <15743.c222099450@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222099450
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this patch: https://github.com/abbradar/nixpkgs/commit/abbd93024b8f0c61469f96782bbb28493daeb4ef . Notice that I haven't tested this but it should work -- if it would help, I'll push it to master.

Regarding documentation, to rephrase my question: where did you expect (and would like to see) those functions and fields documented? For example, we do have (very brief) explanation of what `symlinkJoin` does but buried in the file where it's defined. and I think no explanation at all what e.g. `plugins` do. It would be helpful to know where would a user expect such documentation and what should it describe, because, for instance, I'm very biased about it (accustomed to just `grep`ing for comments in the source code).
