From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot configure systemd sleep settings
Date: Thu, 19 Sep 2019 12:03:50 +0000
Message-ID: <68974.c533098907@nixpkgs.nixlore.dev>
In-Reply-To: <68974@nixpkgs.nixlore.dev>
References: <68974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68974#issuecomment-533098907
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a very low-effort change here would be to add an  `systemd.sleep.extraConfig` option that simply appends lines to the config.  Would you want to make a PR for that?
