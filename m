From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update elm to 0.14.
Date: Sun, 28 Dec 2014 16:48:04 +0000
Message-ID: <5488.c68212254@nixpkgs.nixlore.dev>
In-Reply-To: <5488@nixpkgs.nixlore.dev>
References: <5488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5488#issuecomment-68212254
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question.
- elm-get has been deprecated in favour of elm-package.
- elm-repl works with elm 0.13 so is still OK
- elm-reactor has been updated for 0.14 but it seems to be either / or. I can keep the current package which works with 0.13 or I update and people can't keep using it for 0.14.
- elm-server works with elm 0.13

So everything works except for elm-reactor where we'd have to choose between a version for 0.14 or 0.13. Which one do you prefer?
