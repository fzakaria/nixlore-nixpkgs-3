From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rspamd's sytemd unit has invalid RuntimeDirectory setting
Date: Sat, 23 Jul 2016 00:11:55 +0000
Message-ID: <17144.c234685622@nixpkgs.nixlore.dev>
In-Reply-To: <17144@nixpkgs.nixlore.dev>
References: <17144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17144#issuecomment-234685622
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From looking at the service module, I wonder whether `WorkingDirectory` was intended here. I also see a few other things that could be cleaned up, but I don't use this myself so I'm hesitant to do anything about it ...
