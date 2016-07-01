From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add system-wise kbd search path
Date: Fri, 01 Jul 2016 12:35:45 +0000
Message-ID: <16642.c229935733@nixpkgs.nixlore.dev>
In-Reply-To: <16642@nixpkgs.nixlore.dev>
References: <16642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16642#issuecomment-229935733
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more investigation, adding it to `current-system` would require modifying `activation/top-level.nix` for just `kbd` (which I don't like). I can also use `/etc/kbd` or something but I don't like to link to data directories in `/etc`. Any other ideas?
