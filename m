From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Tue, 29 Dec 2026 16:39:42 +0000
Message-ID: <445146.c8192563189@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#issuecomment-8192563189
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229163942.rraCJ1V202y1FPu80--TP752b9rLO63p3F7xDSI-QPo@z>

> It also claims that they apply to systemd-firstboot. Has anyone contacted upstream about this docs-implementation disparity? If they are open for a patch that makes the implementation match the current docs, our side would have a much easier time because then we could get rid of the global vars and not wrap localectl.

> But in the meantime, could you consider merging this with the global variables and maybe a link to an upstream issue in the comments? Because currently, using NixOS with anything other than the default (English) language and keyboard is a rabbit hole of things not working for esoteric reasons (for instance, I only learned about this PR because a broken localectl has downstream consequences in KDE Plasma).

If we just ship this without reaching out to upstream, it likely won't ever get fixed. Please raise this with upstream, ideally sending a PR to fix it.
