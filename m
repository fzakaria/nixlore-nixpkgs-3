From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: document that *Alias options support comma separated values
Date: Tue, 13 Feb 2018 23:40:37 +0000
Message-ID: <34843.c365443740@nixpkgs.nixlore.dev>
In-Reply-To: <34843@nixpkgs.nixlore.dev>
References: <34843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34843#issuecomment-365443740
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. (I think that'd require a custom merge function, due to the commas, but definitely possible.)

I'm always unsure of how much abstraction to put into NixOS modules :-/ I have no strong opinion whether to continue with str type (maps directly to postfix documentation) or to make it a listOf str, with custom merge function.
