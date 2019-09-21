From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-14 cannot be enabled alongside some other desktop environemnts
Date: Sat, 21 Sep 2019 16:38:41 +0000
Message-ID: <69208.c533812039@nixpkgs.nixlore.dev>
In-Reply-To: <69208@nixpkgs.nixlore.dev>
References: <69208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69208#issuecomment-533812039
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `services.gvfs.package` xfce uses a special build of gvfs without samba and lxqt just uses the toplevel one. So perhaps we can make `lxqt` setting have lower priority.
