From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 43.0.3 -> 43.0.4
Date: Fri, 15 Jan 2016 07:55:06 +0000
Message-ID: <12205.c171895763@nixpkgs.nixlore.dev>
In-Reply-To: <12205@nixpkgs.nixlore.dev>
References: <12205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12205#issuecomment-171895763
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why `firefox-bin` has no wrapper? Our wiki even [has work-around for that](https://nixos.org/wiki/Firefox). Now I changed FF-like browsers to be wrapped by default #12299, as almost all people want that version, so why not the same for `firefox-bin` as well?
