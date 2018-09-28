From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trackpoint stops working sporadically on Lenovo X1 Carbon
Date: Fri, 28 Sep 2018 08:03:05 +0000
Message-ID: <19022.c425355836@nixpkgs.nixlore.dev>
In-Reply-To: <19022@nixpkgs.nixlore.dev>
References: <19022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19022#issuecomment-425355836
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing again today. Trackpad responds ~30s after load. Pointer is unresponsive until I `modprobe -rv psmouse` and `modprobe -v psmouse`.
