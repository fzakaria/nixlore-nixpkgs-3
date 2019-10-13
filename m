From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: do not lock up with plymouth
Date: Sun, 13 Oct 2019 07:34:26 +0000
Message-ID: <71061.c541394818@nixpkgs.nixlore.dev>
In-Reply-To: <71061@nixpkgs.nixlore.dev>
References: <71061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71061#issuecomment-541394818
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, did a quick test of #71064 to see if lightdm had the same switch configuration issue as gdm, which was the case, so we really need to remove the conflict.
