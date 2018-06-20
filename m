From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Log stage-{1,2} output to secondary consoles
Date: Wed, 20 Jun 2018 11:44:39 +0000
Message-ID: <42255.c398720588@nixpkgs.nixlore.dev>
In-Reply-To: <42255@nixpkgs.nixlore.dev>
References: <42255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42255#issuecomment-398720588
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or even `cat /sys/class/tty/console/active | tr -s \  \\n|head -n-1`
