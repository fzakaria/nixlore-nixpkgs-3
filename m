From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting root's shell throws an error
Date: Sat, 13 Apr 2019 12:01:41 +0000
Message-ID: <3688.c482803098@nixpkgs.nixlore.dev>
In-Reply-To: <3688@nixpkgs.nixlore.dev>
References: <3688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3688#issuecomment-482803098
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a the same issue but that was because I was setting the home of root: Don't set the home of root. you can set `users.extraUsers.root.openssh.authorizedKeys.keys` however.

Commented because this is showing up in google.
