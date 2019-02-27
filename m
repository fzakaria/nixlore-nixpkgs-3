From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPlugins: init vfs.{sftp, libarchive}
Date: Wed, 27 Feb 2019 21:26:19 +0000
Message-ID: <56467.c468037269@nixpkgs.nixlore.dev>
In-Reply-To: <56467@nixpkgs.nixlore.dev>
References: <56467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56467#issuecomment-468037269
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, after looking at some issues in the vfs.rar repo, I found that there is no more need for this plugin as rar support is provided in vfs.libarchive ([xbmc/vfs.rar#29](https://github.com/xbmc/vfs.rar/issues/29)). Shall I remove it?

Yes, I think this is proof that this is true https://github.com/xbmc/vfs.libarchive/blob/2ba11021ef58cf7fa9ca1051e5c0d558cd2a04bc/vfs.libarchive/addon.xml.in#L11

> For the RAR and Libarchive plugin, I confess I haven't been able to see how I can get Kodi to recognize an archive, but it might be just a UI issue.

I've tested this simply by archiving a video into a `.7z` and then I was able to view it within the library :+1: 
This was with only the `vfs.libarchive` addon enabled.
