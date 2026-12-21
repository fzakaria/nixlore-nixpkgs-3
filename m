From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre-next-2: init at 2.3.3
Date: Mon, 21 Dec 2026 18:35:13 +0000
Message-ID: <501287.rc5006085621@nixpkgs.nixlore.dev>
In-Reply-To: <501287.patch.a84e20293ac9@nixpkgs.nixlore.dev>
References: <501287@nixpkgs.nixlore.dev> <501287.patch.a84e20293ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501287#discussion_r5006085621
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next-2/package.nix b/pkgs/by-name/og/ogre-next-2/package.nix

Actually, MoltenVK/KosmicKrisp mean vulkan can exist on macOS, and Zink means that so does opengl, on top of vulkan. Unless this causes problems, I don't see any reason to disable them.
