From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Fri, 23 Oct 2015 18:10:50 +0000
Message-ID: <9133.c150651419@nixpkgs.nixlore.dev>
In-Reply-To: <9133@nixpkgs.nixlore.dev>
References: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133#issuecomment-150651419
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS live CD 15.09, touchpad doesn't work on Eurocom P7. However the touchpad is detected according to `xinput --list`. It shows `SynPS/2 Synaptics Touchpad`. A normal mouse connected via USB works though. The left and right buttons work, but you can't move the mouse.
