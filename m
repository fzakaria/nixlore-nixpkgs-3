From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add programs.wireshark option
Date: Fri, 17 Feb 2017 16:29:43 +0000
Message-ID: <22882.c280697669@nixpkgs.nixlore.dev>
In-Reply-To: <22882@nixpkgs.nixlore.dev>
References: <22882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22882#issuecomment-280697669
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Without statid gid this would break with `users.mutableUsers = false;` (if I remember correctly, that is).
