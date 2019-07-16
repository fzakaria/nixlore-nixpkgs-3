From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Tue, 16 Jul 2019 11:50:59 +0000
Message-ID: <58209.c511783511@nixpkgs.nixlore.dev>
In-Reply-To: <58209@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#issuecomment-511783511
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading this code again after some time, I wonder if that is the right way to create the wrapper.
The problem was/is I think, that there is no sane way to reuse the upstream service file without overriding the original `dunst` derivation. If someone has a suggestion how to do this properly, I would very much like to hear it.
