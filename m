From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 09:31:49 +0000
Message-ID: <55587.c462685173@nixpkgs.nixlore.dev>
In-Reply-To: <55587@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#issuecomment-462685173
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for stepping through the feedback. Although the program starts for me, it doesn't detect a YubiKey for me (`yubikey-personalization-gui` is installed in my `nixos-config` and detects it). Am I missing any additional `udev` rules? In that case we should document this i.e. in `doc/package-notes.xml`.
