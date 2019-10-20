From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add pulseaudio to buildInputs
Date: Sun, 20 Oct 2019 17:41:38 +0000
Message-ID: <71449.c544274217@nixpkgs.nixlore.dev>
In-Reply-To: <71449@nixpkgs.nixlore.dev>
References: <71449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71449#issuecomment-544274217
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt can you change this to use `autopatchelfHook`, and add `pulseaudio` to `autoPatchelfLibs`?
