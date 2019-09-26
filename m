From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: Unable to do a "Detachable" or "Headless" start of the first VM
Date: Thu, 26 Sep 2019 16:55:56 +0000
Message-ID: <69408.c535593385@nixpkgs.nixlore.dev>
In-Reply-To: <69408@nixpkgs.nixlore.dev>
References: <69408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69408#issuecomment-535593385
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try `VirtualBoxVM --startvm 'VM_NAME' --separate`? This seems to be the same thing as detachable start from the GUI.
