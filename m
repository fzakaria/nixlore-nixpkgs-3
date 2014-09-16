From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: Cleanup in case reload fails
Date: Tue, 16 Sep 2014 18:48:28 +0000
Message-ID: <4114.c55793598@nixpkgs.nixlore.dev>
In-Reply-To: <4114@nixpkgs.nixlore.dev>
References: <4114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4114#issuecomment-55793598
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm looking into a way to handle reload failures now. I think it would be best to call the script and examine the output directly to determine how to handle the success / failure.
