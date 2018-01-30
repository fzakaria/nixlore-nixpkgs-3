From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminal broken under NixOS-17.09.2826.5141f28405e
Date: Tue, 30 Jan 2018 12:42:41 +0000
Message-ID: <34364.c361582044@nixpkgs.nixlore.dev>
In-Reply-To: <34364@nixpkgs.nixlore.dev>
References: <34364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34364#issuecomment-361582044
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird thing is that `~nix~case~hack~` is only used in [`archive.cc`](https://github.com/NixOS/nix/blob/master/src/libutil/archive.cc) and only if you are on a mac. So how does this get into anything linux related at all?
