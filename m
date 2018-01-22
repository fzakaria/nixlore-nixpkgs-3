From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Mon, 22 Jan 2018 14:48:00 +0000
Message-ID: <34042.c359444646@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359444646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running graphical applications through sudo is often what causes a permissions problem.

Anyways, it is not a Plasma issue – no modern graphical application supports it; if it works, it is only by accident. Though some applications, for example, Wireshark, do show a warning you propose.
