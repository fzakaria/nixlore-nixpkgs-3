From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Sun, 11 Aug 2019 20:38:24 +0000
Message-ID: <66187.c520258497@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-520258497
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 If user services don't get started or stopped properly when switching generation that seems like a major issue. Not so much because user services are likely to be absolutely critical (which I expect is rare) but because it means a whole class of changes to the configuration are broken, it's not obvious why it's happening, and it requires non-trivial user intervention to work around. Could this be documented so prominently that it would be almost impossible to miss? I would have certainly appreciated it if every [option](https://nixos.org/nixos/options.html) which starts a user service linked to a quick explanation and workaround.
