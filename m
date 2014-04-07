From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Mon, 07 Apr 2014 13:39:19 +0000
Message-ID: <2159.c39730254@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39730254
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding faacSupport = true to nixos package overrides, but I'm still unsure on how to check whether it was built with faac or not. Help appreciated in determining whether this change is correct or not.
