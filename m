From: "dkarvik" <dkarvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Tue, 26 Apr 2016 06:57:01 +0000
Message-ID: <8318.c214637684@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-214637684
X-GitHub-Login: dkarvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a tide-over for others experiencing this, I modified my /etc/fonts/fonts.conf, to use the absolute path to the conf.d folder, it isn't a great fix, but it saves me from experiencing Oswalds Font everywhere!
