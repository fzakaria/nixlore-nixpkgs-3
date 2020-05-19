From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Tue, 19 May 2020 00:06:05 +0000
Message-ID: <88101.c630497998@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-630497998
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that seems pretty weird as gnome doesn't launch through that code path (it just uses the upstream session files).

The last trunk-combined eval reports a  gnome test failure: https://hydra.nixos.org/build/119237820. I didn't investigate it further, but it could be an unrelated issue.
