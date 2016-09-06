From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vp: fix build
Date: Tue, 06 Sep 2016 13:55:18 +0000
Message-ID: <18353.c244957503@nixpkgs.nixlore.dev>
In-Reply-To: <18353@nixpkgs.nixlore.dev>
References: <18353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18353#issuecomment-244957503
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee Please check the binary on the latest xterm with sixel enabled. That is, check that it is compiled with '--enable-sixel-graphics', and start the xterm with `-ti vt340`. The binary prints out binary code which is interpreted by xterm to show the graphics.

(I have only sporadic internet access now, and may take a little time to respond.)
