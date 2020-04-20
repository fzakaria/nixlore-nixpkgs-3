From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIME-type association: Calibre regularly makes itself the default application
Date: Mon, 20 Apr 2020 11:59:53 +0000
Message-ID: <85587.c616506643@nixpkgs.nixlore.dev>
In-Reply-To: <85587@nixpkgs.nixlore.dev>
References: <85587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85587#issuecomment-616506643
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently changed calibre @schmittlauch and it seems a bunch of distro's have downstream patches because calibre is overdoing mime type associations and whole bunch of other stuff.
If you're up to it, perhaps you can try to translate such changes from other distros by looking at their build expressions https://repology.org/project/calibre/versions.
