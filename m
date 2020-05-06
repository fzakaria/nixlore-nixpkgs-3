From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodelife: 0.9.0.129 -> 0.9.1.132
Date: Wed, 06 May 2020 22:22:18 +0000
Message-ID: <86971.c624922082@nixpkgs.nixlore.dev>
In-Reply-To: <86971@nixpkgs.nixlore.dev>
References: <86971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86971#issuecomment-624922082
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak It's not smart enough to update that kind of hash / source url scheme. The way forward is to probably make a `passthru.updateScript` that does it, and eventually nixpkgs-update will support running those scripts. https://github.com/ryantm/nixpkgs-update/issues/182
