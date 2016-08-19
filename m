From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix perl package CatalystXScriptServerStarman (and indirectly, hydra)
Date: Fri, 19 Aug 2016 19:06:15 +0000
Message-ID: <17673.c241107477@nixpkgs.nixlore.dev>
In-Reply-To: <17673@nixpkgs.nixlore.dev>
References: <17673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17673#issuecomment-241107477
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar that doesn't seem related to this change. It looks like NixOps is failing to connect to the instances it is deploying. 

One thing to highlight: I notice the message “setting state version to 16.09”. I have not tested this with `16.09` (which I didn't know existed, by the way), but with `nixpkgs/master` from 8 days ago when I submitted this pull-request. And I actually tried deploying this with NixOps to EC2, and it worked fine. In any case, this SSH issue seems unrelated.
