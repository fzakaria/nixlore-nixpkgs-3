From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] network-manager: update to 1.0.0
Date: Wed, 14 Jan 2015 21:33:56 +0000
Message-ID: <5754.c69996292@nixpkgs.nixlore.dev>
In-Reply-To: <5754@nixpkgs.nixlore.dev>
References: <5754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5754#issuecomment-69996292
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok removing the `echo "Alias=..." >>` line in the networkmanager package seems to be the trick. I don't think that line is needed in any way.
However the problem remains, my gnome shell is unable to even show the wifi icon. However nmtui seems to work. Maybe it's a matter of upgrading gnome to 3.14, but I don't see any error so far.
