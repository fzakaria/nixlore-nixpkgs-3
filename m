From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd no longer builds
Date: Fri, 29 Apr 2016 09:35:01 +0000
Message-ID: <15074.c215669339@nixpkgs.nixlore.dev>
In-Reply-To: <15074@nixpkgs.nixlore.dev>
References: <15074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15074#issuecomment-215669339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we should patch this single package, unless there are (many) others using `exec_prefix` in this meaning.
