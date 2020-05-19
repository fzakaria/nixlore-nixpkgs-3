From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Tue, 19 May 2020 13:44:54 +0000
Message-ID: <88136.c630828727@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-630828727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not `.override { youtubeSupport = false; }` work? I would expect it to be just picked up from user path if not in wrapper.
