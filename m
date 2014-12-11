From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Allow disabling the network interface.
Date: Thu, 11 Dec 2014 22:58:41 +0000
Message-ID: <5300.c66705001@nixpkgs.nixlore.dev>
In-Reply-To: <5300@nixpkgs.nixlore.dev>
References: <5300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5300#issuecomment-66705001
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very sorry about that, but it doesn't work. Seems like I broke the whole virtualbox module and now VirtualBox is not even installed to the profile, no matter the setting of addNetworkInterface.

Can someone spot the problem?
