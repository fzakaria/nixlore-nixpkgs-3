From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales should include `C.UTF-8`
Date: Wed, 20 Mar 2019 22:31:19 +0000
Message-ID: <57974.c475054522@nixpkgs.nixlore.dev>
In-Reply-To: <57974@nixpkgs.nixlore.dev>
References: <57974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57974#issuecomment-475054522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Make sense to add it to glibcLocales too. I had the intention it would actually look in both places. But maybe this is not the case if `LOCALE_ARCHIVE` is exported as environment variable.
