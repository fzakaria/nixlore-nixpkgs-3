From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Key repeat rate changed
Date: Wed, 01 Feb 2017 08:34:59 +0000
Message-ID: <22164.c276600887@nixpkgs.nixlore.dev>
In-Reply-To: <22164@nixpkgs.nixlore.dev>
References: <22164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22164#issuecomment-276600887
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dunno why it would spontaneously change, but check out `services.xserver.autoRepeatDelay` and  `services.xserver.autoRepeatInterval`.
