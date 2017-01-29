From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allow multiple SOCKS service instances
Date: Sun, 29 Jan 2017 16:47:53 +0000
Message-ID: <22216.c275926882@nixpkgs.nixlore.dev>
In-Reply-To: <22216@nixpkgs.nixlore.dev>
References: <22216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22216#issuecomment-275926882
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree about this one. Right now you need to use containers and iptables to provide multiple uplink, or any service, instances. There was some discussion previously about this initiated by @MarcWeber(can't remember the PR..) but I got the feeling that many members were against having named multiple service instances like this. Perhaps @nbp or @edolstra can chime in?
