From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia building failure for linux 5
Date: Wed, 20 Mar 2019 13:15:09 +0000
Message-ID: <57062.c474823283@nixpkgs.nixlore.dev>
In-Reply-To: <57062@nixpkgs.nixlore.dev>
References: <57062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57062#issuecomment-474823283
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know how to switch to unstable for specific packages, but not for services. I'm assuming that what I need to update is `services.xserver.videoDrivers = [ "nvidia" "intel" ];`. But I only know how to get `unstable-pkgs = import <unstable> {};`. How do I get `unstable-services`?
