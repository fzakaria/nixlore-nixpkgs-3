From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: make lightdm the default
Date: Wed, 01 Nov 2017 22:30:23 +0000
Message-ID: <30890.c341262663@nixpkgs.nixlore.dev>
In-Reply-To: <30890@nixpkgs.nixlore.dev>
References: <30890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-341262663
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another note - [lightdm can't be convinced to log to journal](https://github.com/NixOS/nixpkgs/issues/26172) which some find valuable (if anything for consistency with other DMs).
