From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsession: Update DBus activation environment
Date: Thu, 21 Apr 2016 10:16:43 +0000
Message-ID: <14741.c212844605@nixpkgs.nixlore.dev>
In-Reply-To: <14741@nixpkgs.nixlore.dev>
References: <14741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14741#issuecomment-212844605
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly we also need to fix this in release. We might use the current patch for release and update D-Bus and use the new command in master. I haven't tested if we actually have this bug in release though.
