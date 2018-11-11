From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Sun, 11 Nov 2018 22:11:51 +0000
Message-ID: <31889.c437709898@nixpkgs.nixlore.dev>
In-Reply-To: <31889@nixpkgs.nixlore.dev>
References: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889#issuecomment-437709898
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we use the official Guest Additions ISO. I guess we could build it from source, but I wonder if there is some issue preventing VirtualBox from support 1.19? Closing this for now. You can track VirtualBox's support for 1.19 here:

https://www.virtualbox.org/ticket/17070
