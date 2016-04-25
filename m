From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ordereddict: do not restrict to python2.6
Date: Mon, 25 Apr 2016 17:09:59 +0000
Message-ID: <14984.c214445457@nixpkgs.nixlore.dev>
In-Reply-To: <14984@nixpkgs.nixlore.dev>
References: <14984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14984#issuecomment-214445457
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this one as well and found indeed that some packages > 2.6 depended upon it.
Some of these backported libraries cause problems when included with newer versions of the interpreter, whereas others are still expected to be installed.
