From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot.nix: fallback to interactive password entry when no keyfile found
Date: Sat, 14 Oct 2017 19:38:16 +0000
Message-ID: <30416.c336661732@nixpkgs.nixlore.dev>
In-Reply-To: <30416@nixpkgs.nixlore.dev>
References: <30416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30416#issuecomment-336661732
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good point -- I was mostly thinking of the case of unlocking / : if it is not available, the system just doesn't boot.
What should I do ? adding an option `required` guarding this fallback mechanism ? Adding a timeout to the `cryptsetup` prompt ?
