From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Fri, 20 Dec 2019 14:32:01 +0000
Message-ID: <75867.c567944382@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-567944382
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I thought `mkDefault` would take care of that, but apparently not. Is the only way to fix things like these to hardcode a specific priority @worldofpeace?
