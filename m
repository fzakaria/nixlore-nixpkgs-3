From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: unbreak "make install"
Date: Mon, 26 Dec 2016 16:16:51 +0000
Message-ID: <21427.c269223886@nixpkgs.nixlore.dev>
In-Reply-To: <21427@nixpkgs.nixlore.dev>
References: <21427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21427#issuecomment-269223886
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make install` works fine on linux, so could you please mention in the comment that this is a mac-specific fix?  Otherwise somebody might accidentally remove it in the future.

LGTM otherwise.
