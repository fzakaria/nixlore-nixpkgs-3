From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: broken with lsof 4.90
Date: Wed, 25 Apr 2018 18:05:11 +0000
Message-ID: <39496.c384380420@nixpkgs.nixlore.dev>
In-Reply-To: <39496@nixpkgs.nixlore.dev>
References: <39496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39496#issuecomment-384380420
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lsof 4.91` seems to fix this, `ecryptfs` test suceeds.
