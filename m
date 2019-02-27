From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPlugins: init vfs.{sftp, libarchive}
Date: Wed, 27 Feb 2019 17:14:47 +0000
Message-ID: <56467.c467949460@nixpkgs.nixlore.dev>
In-Reply-To: <56467@nixpkgs.nixlore.dev>
References: <56467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56467#issuecomment-467949460
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the recent v18 update, Kodi moved the support for some filesystems into binary add-ons (including SFTP which I was using). Now, adding nixpkgs.config.kodi.enableVFSSFTP = true in the configuration brings back SFTP sources (and similar with RAR and Libarchive) \o/

I think this article would describe this change pretty well for those observing:
- https://kodi.tv/article/kodi-v18-binary-add-ons-repository
