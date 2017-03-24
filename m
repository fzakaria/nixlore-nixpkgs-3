From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Fri, 24 Mar 2017 09:39:00 +0000
Message-ID: <24172.c288975941@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-288975941
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reverting a5aa9269027d638b80fe1f23bcf8887ca80d034b in 4e57e7f7c6db9a9c00f527eff80cb37890ba516d I am able to run gdm in a VM again, `nixos.tests.gnome3-gdm` is still failing.
