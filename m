From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: NameError: name 're' is not defined
Date: Mon, 29 Oct 2018 08:01:06 +0000
Message-ID: <49372.c433819229@nixpkgs.nixlore.dev>
In-Reply-To: <49372@nixpkgs.nixlore.dev>
References: <49372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49372#issuecomment-433819229
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that your local ranger config, in `commands.py`, does not have an `import re` statement
