From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mysql: properly quote database.name
Date: Sat, 13 Jan 2018 16:45:44 +0000
Message-ID: <33821.c357448736@nixpkgs.nixlore.dev>
In-Reply-To: <33821@nixpkgs.nixlore.dev>
References: <33821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33821#issuecomment-357448736
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://stackoverflow.com/questions/11321491/when-to-use-single-quotes-double-quotes-and-backticks-in-mysql, backticks should be used to quote identifiers that might be the same as reserved keywords, so +1 from me.
