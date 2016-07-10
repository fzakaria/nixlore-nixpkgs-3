From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Sun, 10 Jul 2016 19:11:42 +0000
Message-ID: <16641.c231605497@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-231605497
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timsears are you using the updated guest additions or just the updated client? It's not exactly obvious but I think the error is entirely with VirtualBox Guest Additions not the actual VirtualBox client.

I'm thinking we should just revert everybody back to 5.0.12 until VirtualBox team has figured out all of the issues.
