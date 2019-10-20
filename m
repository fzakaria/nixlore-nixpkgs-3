From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add pulseaudio to buildInputs
Date: Sun, 20 Oct 2019 18:23:40 +0000
Message-ID: <71449.c544278062@nixpkgs.nixlore.dev>
In-Reply-To: <71449@nixpkgs.nixlore.dev>
References: <71449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71449#issuecomment-544278062
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, adding pulseaudio to `autoPatchelfLibs` won't work - `autoPatchelfHook` still won't know it needs to add it to RPATH. nvm, LGTM.
