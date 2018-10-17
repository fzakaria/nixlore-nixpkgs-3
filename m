From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM gone in 18.09?
Date: Wed, 17 Oct 2018 06:35:56 +0000
Message-ID: <47760.c430507140@nixpkgs.nixlore.dev>
In-Reply-To: <47760@nixpkgs.nixlore.dev>
References: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760#issuecomment-430507140
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, this could be helpful! Is upower running on your system? You may need to enable it, perhaps the default or KDE's effect on the option `services.upower.enable` changed.
