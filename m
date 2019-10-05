From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Sat, 05 Oct 2019 05:29:54 +0000
Message-ID: <69559.c538618273@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-538618273
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Yes my `system-config-printer` app found the printers that were already configured in cups through the web interface as well. The symptoms @noneucat is showing appear to be identical to mine.

I left this issue open because the #69404 fixes haven't made their way into master yet as `staging-next` hasn't been merged in since you added the fix there. Builds have been failing for `trunk-combined` for a week and a half or so. I figured with the `19.09` release going on those things would be resolved in time so just being patient.

It might be more urgent for @noneucat but I've just been booting into my earlier config to print, it's not an everyday activity for me.
