From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: During shutdown systemd hangs: Stopping Permit User Sessions
Date: Wed, 21 Aug 2013 08:30:29 +0000
Message-ID: <829.c23002446@nixpkgs.nixlore.dev>
In-Reply-To: <829@nixpkgs.nixlore.dev>
References: <829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/829#issuecomment-23002446
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check your journal, you might see a systemd crash that you can report upstream.  The one I get consistently is https://github.com/NixOS/nixos/issues/207
