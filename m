From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: 2.0.3 -> 2.0.4
Date: Thu, 23 Aug 2018 17:34:30 +0000
Message-ID: <45385.c415504242@nixpkgs.nixlore.dev>
In-Reply-To: <45385@nixpkgs.nixlore.dev>
References: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385#issuecomment-415504242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to want `libblkid` to detect other files-systems now to avoid overriding them: https://gitlab.com/cryptsetup/cryptsetup/blob/master/docs/v2.0.4-ReleaseNotes#L25
