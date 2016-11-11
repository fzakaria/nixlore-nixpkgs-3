From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayManager module: Add assertion to have at least one session
Date: Fri, 11 Nov 2016 09:35:45 +0000
Message-ID: <11425.c259918511@nixpkgs.nixlore.dev>
In-Reply-To: <11425@nixpkgs.nixlore.dev>
References: <11425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11425#issuecomment-259918511
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to disallow `~/.xsession` unless specified in the configuration?  Or make the user `~/.xsession` as one of the possible window/desktop manager option?
