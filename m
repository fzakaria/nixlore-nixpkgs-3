From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird has no Wayland support
Date: Wed, 04 Mar 2020 10:02:03 +0000
Message-ID: <72405.c594429582@nixpkgs.nixlore.dev>
In-Reply-To: <72405@nixpkgs.nixlore.dev>
References: <72405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72405#issuecomment-594429582
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, thunderbird is already built with wayland support in nixpkgs. However, for it to actually use the wayland backend, you need to start it with `MOZ_ENABLE_WAYLAND=1`. Would you mind testing if adding MOZ_ENABLE_WAYLAND works for you ?
In that case we could add MOZ_ENABLE_WAYLAND to the wrapper.
