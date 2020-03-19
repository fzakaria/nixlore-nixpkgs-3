From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Thu, 19 Mar 2020 23:26:53 +0000
Message-ID: <81284.c601462177@nixpkgs.nixlore.dev>
In-Reply-To: <81284@nixpkgs.nixlore.dev>
References: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-601462177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have removed malcontent from flatpak on master since it has a dependency cycle in the latest version (https://gitlab.freedesktop.org/pwithnall/malcontent/-/merge_requests/38). And now did the same on release-20.03 branch as it is nowhere near usable without any integration: e8701fe486266edc600abb1f7399a48779cab995
