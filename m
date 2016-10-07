From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch*: print a trace warning about md5 deprecation
Date: Fri, 07 Oct 2016 18:17:30 +0000
Message-ID: <19334.c252323882@nixpkgs.nixlore.dev>
In-Reply-To: <19334@nixpkgs.nixlore.dev>
References: <19334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19334#issuecomment-252323882
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use `lib.warn` instead of `builtins.trace`? Otherwise, 👍
