From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Sun, 17 Mar 2019 19:03:37 +0000
Message-ID: <57622.c473704554@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-473704554
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so coming back to this one, seems `realgud` already has a `.nosearch` file in the source tree, however it disappears as it is not part of the MELPA packaging. See: https://github.com/realgud/realgud/blob/master/realgud/.nosearch

I will look into if there is some way to persist it. Should it be declared in the MELPA defintion perhaps?
