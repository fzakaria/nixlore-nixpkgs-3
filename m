From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: Daemon already running
Date: Fri, 10 Aug 2018 16:14:09 +0000
Message-ID: <44854.c412131379@nixpkgs.nixlore.dev>
In-Reply-To: <44854@nixpkgs.nixlore.dev>
References: <44854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44854#issuecomment-412131379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pulseaudio also works fine with just the user service and without `pulseaudio --start`.

PulseAudio is socket activated nowadays so the line should be removed.
