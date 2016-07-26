From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Tue, 26 Jul 2016 23:07:00 +0000
Message-ID: <16570.c235433291@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-235433291
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that line the very last line of `packed-refs` by any chance? Is there a trailing `\n` ?
