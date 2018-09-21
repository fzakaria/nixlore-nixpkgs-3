From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk6Version 6.3.2 -> 6.4.1
Date: Fri, 21 Sep 2018 12:48:32 +0000
Message-ID: <47118.c423519480@nixpkgs.nixlore.dev>
In-Reply-To: <47118@nixpkgs.nixlore.dev>
References: <47118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47118#issuecomment-423519480
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This required some small changes to the way plugins are installed but other than that it is fine. I tested this and found the ES upgrade to be fine however Kibana can end up with a corrupt index, this seems to be part of the upgrade process and not to do with this package
