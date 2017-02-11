From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce-timer-plugin: init at 1.6.0
Date: Sat, 11 Feb 2017 22:08:16 +0000
Message-ID: <22563.r21395222@nixpkgs.nixlore.dev>
In-Reply-To: <22563@nixpkgs.nixlore.dev>
References: <22563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22563#pullrequestreview-21395222
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding `hardeningDisable = [ "format" ];` fixes the build, but it would be nice to test using the plugin for a while before merging.
