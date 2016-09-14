From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos successfully activate broken systemd timer
Date: Wed, 14 Sep 2016 20:55:00 +0000
Message-ID: <18593.c247150194@nixpkgs.nixlore.dev>
In-Reply-To: <18593@nixpkgs.nixlore.dev>
References: <18593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18593#issuecomment-247150194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the activation script really can afford to exit with failure. You would have a half-started system. IMHO it's better to try to keep going and get as close to success as possible.
