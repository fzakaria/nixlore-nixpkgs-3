From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: mark as broken
Date: Mon, 14 Mar 2016 11:03:28 +0000
Message-ID: <13900.c196260625@nixpkgs.nixlore.dev>
In-Reply-To: <13900@nixpkgs.nixlore.dev>
References: <13900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13900#issuecomment-196260625
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clue is in the error code: xsltproc [returns](http://xmlsoft.org/XSLT/xsltproc.html) 5 if there's an error in the stylesheet.
