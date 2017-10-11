From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locatedb: fix startup fail due to systemd path capabilities
Date: Wed, 11 Oct 2017 11:20:12 +0000
Message-ID: <30312.c335778051@nixpkgs.nixlore.dev>
In-Reply-To: <30312@nixpkgs.nixlore.dev>
References: <30312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30312#issuecomment-335778051
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder, if we just could use `systemd-tmpfiles` instead of creating a dedicated service.
