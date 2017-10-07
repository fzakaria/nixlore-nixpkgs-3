From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container should use systemd-run -M <machine>
Date: Sat, 07 Oct 2017 09:42:30 +0000
Message-ID: <30019.c334923276@nixpkgs.nixlore.dev>
In-Reply-To: <30019@nixpkgs.nixlore.dev>
References: <30019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30019#issuecomment-334923276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible by using `--pipe` with the latest systemd release: https://github.com/systemd/systemd/blob/master/NEWS#L102
However I still don't think exposing raw stdin/stdout by default is a good idea for the reason I have given here: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-333611986
