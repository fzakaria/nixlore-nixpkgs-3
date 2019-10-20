From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages ignores Applications dir on darwin
Date: Sun, 20 Oct 2019 17:07:27 +0000
Message-ID: <22893.c544271320@nixpkgs.nixlore.dev>
In-Reply-To: <22893@nixpkgs.nixlore.dev>
References: <22893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22893#issuecomment-544271320
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer The solution you've given for this issue prevents me from being able to wrap Emacs using a different executable name -- essential if I'm to effectively run two copies of Emacs on my machine, one for ERC (for example) and one for editing.

All I need is an ability to specify the name of the app, rather than assuming it is "Emacs". I'll create a PR and link to this issue.
