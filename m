From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.28.2 -> 0.29.0
Date: Fri, 27 Jul 2018 09:50:01 +0000
Message-ID: <43977.c408370413@nixpkgs.nixlore.dev>
In-Reply-To: <43977@nixpkgs.nixlore.dev>
References: <43977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43977#issuecomment-408370413
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My wild guess is that the shebangs needs to be patched on macOS: https://github.com/mpv-player/mpv/blob/master/version.sh#L1
