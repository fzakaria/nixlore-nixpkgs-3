From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Wed, 06 Apr 2016 12:15:11 +0000
Message-ID: <13559.c206344446@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-206344446
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For mdadm, I think we're hitting a timeout for mdadm to finish syncing, but mdadm doesn't let us specify one. I'm assuming here, maybe the sync really fails (can't reproduce locally).
