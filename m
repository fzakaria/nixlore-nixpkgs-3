From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Optionally) Disable PaX SOFTMODE and PT_PAX
Date: Sun, 29 Jan 2017 21:03:53 +0000
Message-ID: <22253.c275945843@nixpkgs.nixlore.dev>
In-Reply-To: <22253@nixpkgs.nixlore.dev>
References: <22253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22253#issuecomment-275945843
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we have a better RBAC story, I'd like to deal with this more at that level, at least for NixOS, I find that potentially much neater than both markings and xattrs (though `paxmark` would still be needed for non-NixOS hosts).
