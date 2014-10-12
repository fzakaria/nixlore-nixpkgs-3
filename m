From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: enable 256 colors
Date: Sun, 12 Oct 2014 16:59:12 +0000
Message-ID: <4502.c58809681@nixpkgs.nixlore.dev>
In-Reply-To: <4502@nixpkgs.nixlore.dev>
References: <4502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4502#issuecomment-58809681
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To actually enable 256 color I had to add 
    term screen-256color
to my ./.screenrc file
