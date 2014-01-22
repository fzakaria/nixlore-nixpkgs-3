From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fixed build for i686 and maybe darwin
Date: Wed, 22 Jan 2014 09:53:34 +0000
Message-ID: <1550.c33006958@nixpkgs.nixlore.dev>
In-Reply-To: <1550@nixpkgs.nixlore.dev>
References: <1550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1550#issuecomment-33006958
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Here is one more patch that hardcodes gcc's path instead of using a wrapper, as you suggested.
