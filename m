From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add plugins
Date: Mon, 13 Oct 2014 19:41:00 +0000
Message-ID: <4499.c58943743@nixpkgs.nixlore.dev>
In-Reply-To: <4499@nixpkgs.nixlore.dev>
References: <4499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-58943743
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga: Oh, you changed existing stuff too? I didn't expect you to do that, but ok :-)

Can you do the cleanup in a separate commit, preserving old attributes for backward compatibility, like `command_T = command-t; # added YYYY-MM-DD`? And then "add plugins"?

(I don't feel strongly about the backward compatibility of vim plugin attributes, but it cost little to add them.)

I still see some upper/lower case mix in package attr + name. Please use lower-case everywhere.
