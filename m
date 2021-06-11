From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad: consider disabling zbar by default
Date: Fri, 11 Jun 2021 14:48:39 +0000
Message-ID: <84845.c859635029@nixpkgs.nixlore.dev>
In-Reply-To: <84845@nixpkgs.nixlore.dev>
References: <84845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84845#issuecomment-859635029
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@muydipalma gst-plugins-bad depends on zbar because it contains a plug-in that decodes bar codes. For webcam app, try [Cheese](https://archlinux.org/packages/extra/x86_64/cheese/).

Also note that this is not really a place for questions like these, https://bbs.archlinux.org/ would probably be better.
