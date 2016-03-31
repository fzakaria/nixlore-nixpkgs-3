From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkRemovedOptionModule: add replacement argument
Date: Thu, 31 Mar 2016 09:54:39 +0000
Message-ID: <14311.c203858069@nixpkgs.nixlore.dev>
In-Reply-To: <14311@nixpkgs.nixlore.dev>
References: <14311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14311#issuecomment-203858069
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure how I should split them then, because I’d have to modify the gpg line in any case; would that lead to a merge conflict on cherry pick?

Oh, right. That's true. We cannot avoid a merge conflict because the file differs (significantly) in both branches already. :-( Well, I guess then there's no advantage to be had from splitting the first commit.
