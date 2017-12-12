From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Background command gets appended to custom Xsession with no option to disable it
Date: Tue, 12 Dec 2017 18:56:54 +0000
Message-ID: <32548.c351153624@nixpkgs.nixlore.dev>
In-Reply-To: <32548@nixpkgs.nixlore.dev>
References: <32548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32548#issuecomment-351153624
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure you're supposed to actually set that option directly, but if you do, try settings `bgSupport = true`.
