From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Tue, 22 Aug 2017 05:42:53 +0000
Message-ID: <28221.c323924874@nixpkgs.nixlore.dev>
In-Reply-To: <28221@nixpkgs.nixlore.dev>
References: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221#issuecomment-323924874
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, I don't think I'll close this just yet, just because I feel like this might be an artifact of another underlying bug somewhere else or something, especially since I don't think the direct nix expression changed. So future debugging may involve seeing if there are other emacs x resources settings that *are* being set (if there are other settings, I haven't checked).

I'll close this though if I find that I cannot reproduce this anymore, or if multiple others say they cannot reproduce this (indicating it's most likely just something do to with my system in particular)... or if this issue becomes so old that everyone uses wayland now.
