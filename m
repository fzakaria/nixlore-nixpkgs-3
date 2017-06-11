From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arphic: init at 0.2.20080216.2
Date: Sun, 11 Jun 2017 23:11:23 +0000
Message-ID: <26482.c307663280@nixpkgs.nixlore.dev>
In-Reply-To: <26482@nixpkgs.nixlore.dev>
References: <26482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26482#issuecomment-307663280
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 For my own edification since I don't have the cleanest shell scripts, what's the reason to prefer `install` over `cp`? Is it that it takes care of the boilerplate-y `mkdir` and `cp` thing and also sets the access permissions correctly?
