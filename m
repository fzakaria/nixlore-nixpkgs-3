From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Thu, 18 Mar 2021 19:32:26 +0000
Message-ID: <45751.c802229473@nixpkgs.nixlore.dev>
In-Reply-To: <45751@nixpkgs.nixlore.dev>
References: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751#issuecomment-802229473
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on 20.09 but unfortunately if I disable wayland the mouse stops working for non-root users and gdm.
