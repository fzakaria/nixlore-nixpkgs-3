From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix services.xserver.extraLayouts under GNOME 3
Date: Sat, 28 Dec 2019 01:07:53 +0000
Message-ID: <76591.r336892073@nixpkgs.nixlore.dev>
In-Reply-To: <76591@nixpkgs.nixlore.dev>
References: <76591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76591#pullrequestreview-336892073
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

Introduced [in 0.6.0](https://github.com/xkbcommon/libxkbcommon/blob/6d83838cc2e89a61d081e6f7f53aa9bccd0ddb34/NEWS#L215-L216), documented in https://xkbcommon.org/doc/current/group__include-path.html. Perhaps gnome-desktop should handle the [other paths](https://github.com/xkbcommon/libxkbcommon/blob/59d2a71383e38d0a1ef1811d25d5d5f7518d9090/xkbcommon/xkbcommon.h#L616-L625) as well.

Will libgnomekbd need patching as well? Or is this patch sufficient for previews to work in control center?
