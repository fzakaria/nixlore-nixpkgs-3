From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Tue, 10 Sep 2019 02:54:31 +0000
Message-ID: <68383.c529746888@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529746888
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And it seems maybe #67942 already implemented the option we need for this.

Yeah, looks like the display managers should get some environment from pam, so that might be best. :+1:
