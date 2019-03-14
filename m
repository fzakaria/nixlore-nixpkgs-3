From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to add options for configuring the IO scheduler for NixOS
Date: Thu, 14 Mar 2019 10:30:54 +0000
Message-ID: <57577.c472793073@nixpkgs.nixlore.dev>
In-Reply-To: <57577@nixpkgs.nixlore.dev>
References: <57577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57577#issuecomment-472793073
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to be allowed to set the IO scheduler for different devices differently. I suggest 2 kinds of settings, one that allows us to set it to be the same for all (any block device), another that sets individual ones. They can be combined so that you can set the scheduler for all, and then individual override it for specific devices.
