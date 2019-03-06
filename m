From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlocate incorrectly warns about lack of user support
Date: Wed, 06 Mar 2019 00:03:58 +0000
Message-ID: <30864.c469910140@nixpkgs.nixlore.dev>
In-Reply-To: <30864@nixpkgs.nixlore.dev>
References: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864#issuecomment-469910140
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's surprising since it works for me without root.

I only experienced issues when the wrong `locate` binary is used. If I recall correctly `findutils` has higher priority and causes this.

Can you check the output of `which locate` or paste whatever error you get?
