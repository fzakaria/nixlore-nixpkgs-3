From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builder doesn't depend on maven
Date: Sun, 21 Sep 2014 15:28:27 +0000
Message-ID: <4179.c56302195@nixpkgs.nixlore.dev>
In-Reply-To: <4179@nixpkgs.nixlore.dev>
References: <4179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4179#issuecomment-56302195
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a major revamp of the maven builder to:
- Run offline so it doesn't go to the internet for dependencies and plugins
- Disable all interactivity in case of errors
- Do "local" publishing of its products to $out and pull in dependencies in the same way

I'll push it in the next few days when I have some time to put into it and it's in a usable state. It should fix this and many other issues.
