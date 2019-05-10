From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxmlb: 0.1.8 -> 0.1.9
Date: Fri, 10 May 2019 01:10:09 +0000
Message-ID: <61201.c491118726@nixpkgs.nixlore.dev>
In-Reply-To: <61201@nixpkgs.nixlore.dev>
References: <61201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61201#issuecomment-491118726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This line](https://github.com/hughsie/libxmlb/blob/2fa733de91666cc88676f3b36c44e23995a00cf0/meson.build#L107) should probably be `cc.find_library('uuid')`. But since we only use it in Linux-specific programs limiting the platforms is fine.
