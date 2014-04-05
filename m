From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Sat, 05 Apr 2014 14:45:51 +0000
Message-ID: <2015.c39640281@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-39640281
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: It has nothing to do with gnome. It has to do with virt-manager trying to use packagekit to decide whether to try the qemu:///system URI. Now that settings are persisted, this will only happen once (connections you add will be used the next time virt-manager starts). I think fixing the initial message is something that should be fixed upstream.
