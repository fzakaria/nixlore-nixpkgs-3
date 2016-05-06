From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroku fails to run due to invalid interpreter
Date: Fri, 06 May 2016 09:29:22 +0000
Message-ID: <15262.c217396372@nixpkgs.nixlore.dev>
In-Reply-To: <15262@nixpkgs.nixlore.dev>
References: <15262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15262#issuecomment-217396372
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, it certainly did work - but I think the change is that they are now depending on `heroku-cli`, and that's what has changed. Previously, I believe everything was just handled by the ruby script... the ruby script that would download node.js and occasionally break there, but that's another story.
