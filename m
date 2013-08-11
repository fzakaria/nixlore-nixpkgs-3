From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: check virtmanager
Date: Sun, 11 Aug 2013 12:35:47 +0000
Message-ID: <61.c22457064@nixpkgs.nixlore.dev>
In-Reply-To: <61@nixpkgs.nixlore.dev>
References: <61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61#issuecomment-22457064
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested virtualisation.libvirtd.enable = true; and that works for me.

virt-manager could use some improvements regarding permissions though. I'm thinking about letting users in group "libvirtd" get access to the libvirtd daemon socket, instead of having it only available to root. This is what Ubuntu does.
