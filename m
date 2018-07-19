From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to prevent a service with startAt from being started on configuration switch
Date: Thu, 19 Jul 2018 23:13:55 +0000
Message-ID: <43821.c406441861@nixpkgs.nixlore.dev>
In-Reply-To: <43821@nixpkgs.nixlore.dev>
References: <43821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43821#issuecomment-406441861
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought using `startAt` was supposed to be equivalent to creating a timer myself.

I think I found my problem though—somehow the link between my version-controlled configuration and the real one got broken.... d'oh! 🤦‍♂️
