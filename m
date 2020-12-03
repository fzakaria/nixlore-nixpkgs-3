From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl reload causes Prosody to read wrong configuration file
Date: Thu, 03 Dec 2020 11:15:57 +0000
Message-ID: <72367.c737876636@nixpkgs.nixlore.dev>
In-Reply-To: <72367@nixpkgs.nixlore.dev>
References: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-737876636
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you `strace` prosody while it's during reload, to confirm?
