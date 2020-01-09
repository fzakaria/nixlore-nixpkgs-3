From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python: fails to build as file not hosted
Date: Thu, 09 Jan 2020 15:53:52 +0000
Message-ID: <77341.c572623455@nixpkgs.nixlore.dev>
In-Reply-To: <77341@nixpkgs.nixlore.dev>
References: <77341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77341#issuecomment-572623455
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be that this is now possible to package the language server. Its packaging was blocked by #29817. Which might just have been resolved by #66299.

In the meantime, the quickfix seems like a good idea, that is, unless you have some free time to attempt the packaging yourself.
