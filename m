From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Tue, 25 Apr 2017 17:58:00 +0000
Message-ID: <25197.c297113631@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297113631
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will test it sometime later today.
Regarding the size issues: The statement of the azure requirements on launchpad are not the whole truth. I have experienced that images were accepted even if they were not on the mentioned boundary and other images with the exact size required as stated by azure documentation that were not accepted. Unfortunately Microsoft engineers were unable to figure out what was the real reason behind this behavior (despite being a severity level A support incident). Nonetheless the old sizing calculation worked fine for me for several hundred images.
