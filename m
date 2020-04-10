From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad: consider disabling zbar by default
Date: Fri, 10 Apr 2020 09:21:13 +0000
Message-ID: <84845.c611954963@nixpkgs.nixlore.dev>
In-Reply-To: <84845@nixpkgs.nixlore.dev>
References: <84845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84845#issuecomment-611954963
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would just override it inside the expression (see the wine part in https://github.com/NixOS/nixpkgs/commit/9332773e5108b096d1e67fb01158cd1a9530e0b0)
