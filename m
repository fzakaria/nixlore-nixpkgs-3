From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Sun, 25 Nov 2018 14:58:16 +0000
Message-ID: <33673.c441446483@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-441446483
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/51030 I add jupyter support for sage. I've added it so that `sage -n jupyter` can start a jupyter notebook with the sagemath kernel. I'm not sure how that would integrate with this service, but I've used the kernel spec definition from here and made it available as `sage.kernelspec`. So if someone wants to integrate that into the jupyter service, that'd be nice.
