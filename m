From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build mozilla: (error: 'RemoveEntry' was not declared in this scope)
Date: Sun, 08 Feb 2015 14:51:07 +0000
Message-ID: <6199.c73413923@nixpkgs.nixlore.dev>
In-Reply-To: <6199@nixpkgs.nixlore.dev>
References: <6199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6199#issuecomment-73413923
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to investigate by starting a `-jsconsole` or `-jsdebugger`?
Sometimes this is just the application.ini which does not list the version as being a compatible version.
