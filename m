From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 13:22:48 +0000
Message-ID: <20016.c257291993@nixpkgs.nixlore.dev>
In-Reply-To: <20016@nixpkgs.nixlore.dev>
References: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257291993
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson i am somewhat confused ..
1. why does the naming change at all? 
2. I think `name` would commonly be something like `some.host.com/foo/bar:latest` right?
3. If I create a docker image with multiple layers which is to be pushed to `some.host.com` shouldn't all layers have this name then? Or put in a different way: The fact that `docker-layer` is being prefixed seems unexpected. I am really not exactly a docker expert so I might be getting something wrong here

Let me try to put something reproducible together. @puffnfresh you wouldn't happen to have something ready would you?
