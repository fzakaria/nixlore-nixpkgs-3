From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Add package.el builder & packages
Date: Tue, 30 Jul 2013 14:01:29 +0000
Message-ID: <664.c21792660@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664#issuecomment-21792660
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Above commits contains some logic to automatically use the more recent version (as determined by `versionOlder`) of emacs packages. Thanks for uncovering this bug for me.
