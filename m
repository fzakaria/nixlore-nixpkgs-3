From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix "warning: not applying UID change ..." warnings
Date: Sun, 30 Oct 2016 08:23:57 +0000
Message-ID: <19599.c257138415@nixpkgs.nixlore.dev>
In-Reply-To: <19599@nixpkgs.nixlore.dev>
References: <19599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19599#issuecomment-257138415
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann: the UID change of the user is easy enough, but you may want to change it also on files somewhere on your disk(s). It seems risky to try something automatically.
