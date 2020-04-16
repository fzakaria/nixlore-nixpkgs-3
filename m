From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Thu, 16 Apr 2020 17:41:20 +0000
Message-ID: <85345.c614796165@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-614796165
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@est31 `ping6` should work perfectly fine on NixOS as well, we just ship it without setuid/capabilities.

> Why can't the wrapper just be added to the package?

This requires a module for technical reasons (e.g. to avoid security issues).
