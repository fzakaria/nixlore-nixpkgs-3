From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool does not work in XFCE
Date: Tue, 19 Dec 2017 12:50:52 +0000
Message-ID: <5298.c352740151@nixpkgs.nixlore.dev>
In-Reply-To: <5298@nixpkgs.nixlore.dev>
References: <5298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5298#issuecomment-352740151
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar You have added `gnome3.mutter` to `buildInputs`, which solved the issue. I still don't think it would necessarily work rather than just open, because at least some of the settings are specific to GNOME.
