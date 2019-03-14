From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Thu, 14 Mar 2019 09:26:00 +0000
Message-ID: <57622.c472769752@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-472769752
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and there is also the case of `realgud` where adding the load path to those scripts which is conflicting with `python` and `js` which is required in a different way by the package, but the filenames will cause them to be wrongly required if they are in the load-path.
