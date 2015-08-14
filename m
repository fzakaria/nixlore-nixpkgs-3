From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to run containers on different "channels" from their hosts
Date: Fri, 14 Aug 2015 15:12:42 +0000
Message-ID: <7467.c131142717@nixpkgs.nixlore.dev>
In-Reply-To: <7467@nixpkgs.nixlore.dev>
References: <7467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7467#issuecomment-131142717
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementing this in a more general manner for all configurations, as @bjornfor suggests, could also allow me to use that mechanism in the configure-from-EC2-userdata work I was doing. I currently specify the channel in a specially formatted comment at the top of the file, but would rather use something standard if it existed.
