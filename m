From: "tahmmee" <tahmmee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault opening alsalib
Date: Fri, 19 Apr 2019 20:34:27 +0000
Message-ID: <57742.c485007465@nixpkgs.nixlore.dev>
In-Reply-To: <57742@nixpkgs.nixlore.dev>
References: <57742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57742#issuecomment-485007465
X-GitHub-Login: tahmmee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a friend look into this for me and suggested I clone from master and rebuild kernel modules.  That resolved it, though I'm not sure what issue is.  Closing since there isn't any more debugging that can be done.  Will keep your suggestions in mind if it happens again to include in issue, thanks.
