From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargoSnapshot uses undefined 'have' command
Date: Fri, 01 Jan 2016 13:17:45 +0000
Message-ID: <7427.c168306091@nixpkgs.nixlore.dev>
In-Reply-To: <7427@nixpkgs.nixlore.dev>
References: <7427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7427#issuecomment-168306091
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This an upstream bug. The `have` command is deprecated in the bash-completion package. Instead, `_have` should be used.
