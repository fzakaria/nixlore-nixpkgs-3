From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gjs: various improvements
Date: Tue, 05 Nov 2019 14:18:46 +0000
Message-ID: <72805.c549842381@nixpkgs.nixlore.dev>
In-Reply-To: <72805@nixpkgs.nixlore.dev>
References: <72805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72805#issuecomment-549842381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, it wants to execute `xcode-select --print-path`. Let’s just not build GIMP with JavaScript support on Darwin.
