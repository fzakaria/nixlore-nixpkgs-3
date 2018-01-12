From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Fri, 12 Jan 2018 20:28:35 +0000
Message-ID: <26090.c357345520@nixpkgs.nixlore.dev>
In-Reply-To: <26090@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#issuecomment-357345520
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the package to 2.0.2. There were some build issues that needed patching (https://github.com/jangernert/FeedReader/issues/593, https://github.com/jangernert/FeedReader/issues/410) and also a runtime issue of missing `org.gnome.FeedReader.Daemon` dbus service. We could create a NixOS module for that but since it was removed on master, we would probably better wait for a next version.
