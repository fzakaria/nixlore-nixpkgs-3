From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Wed, 06 Mar 2019 21:11:40 +0000
Message-ID: <55936.c470278304@nixpkgs.nixlore.dev>
In-Reply-To: <55936@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#issuecomment-470278304
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah yeah, so why not include `Before = [ mpd ];` in this PR?

I did that now, because the costs of it are negligible. The strongest argument against is that this list is hard to complete. A better solution would be to specify these config dependent deps outside of the units. But I'm not aware of such a feature in systemd.
