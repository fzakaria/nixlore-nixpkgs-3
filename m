From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add programs.wireshark option
Date: Mon, 20 Feb 2017 12:34:50 +0000
Message-ID: <22882.c281068218@nixpkgs.nixlore.dev>
In-Reply-To: <22882@nixpkgs.nixlore.dev>
References: <22882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22882#issuecomment-281068218
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite sure gids never change on a rebuild, so this should work? I thought the problem was moving data from one machine to another and then not having deterministic uids/gids for the service the data belongs to?
