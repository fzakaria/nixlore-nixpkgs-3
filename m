From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Thu, 06 Jan 2022 22:13:32 +0000
Message-ID: <34084.c1006973183@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1006973183
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mlen I'm almost done. From your gist, on `default.nix` I added `mesa,libdrm,libxkbcommon,waylad` packages to the `libPath` under `preFixup` and now the button on the chromium allows me to set pin numbers. However, when i press confirm after putting in my pin numbers, an error occurs. 

`[0107/070729.942682:ERROR:daemon_controller_delegate_linux.cc(98)] Failed to enable unit: Unit file chrome-remote-desktop@sepiabrown.service does not exist.
[0107/070729.942888:ERROR:daemon_controller_delegate_linux.cc(204)] Failed to start host.
`
How did you fix the problem?
