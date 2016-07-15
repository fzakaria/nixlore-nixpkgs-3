From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: start display-manager doesn't do anything
Date: Fri, 15 Jul 2016 01:24:43 +0000
Message-ID: <5872.c232837344@nixpkgs.nixlore.dev>
In-Reply-To: <5872@nixpkgs.nixlore.dev>
References: <5872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5872#issuecomment-232837344
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming the issue for 16.03 iso and Windows 10. I knew about issues with Gen. 2 VMs and selected Generation 1. Still X does not start. Google finds quite a few "Xorg problem on Hyper-V" documents, some of which recommend regenerating xorg.conf using `Xorg -configure`. That does not help in this case. The key error message in the log file seems to be `open /dev/dri/card0: No such file of directory`
