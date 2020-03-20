From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldingathome: Make FAHControl be able to start the FAHViewer
Date: Fri, 20 Mar 2020 08:28:42 +0000
Message-ID: <82925.c601584691@nixpkgs.nixlore.dev>
In-Reply-To: <82925@nixpkgs.nixlore.dev>
References: <82925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82925#issuecomment-601584691
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @zimbatm, thanks for merging!

Just a thought: this change makes the fahcontrol package depend on the fahviewer, right? Ie. when one installs fahcontrol, you would always also get fahviewer plus its dependencies. 

Would it be possible to let fahcontrol only depend on fahviewer when building, so that it will find it if it is installed, but not directly depend on it?
