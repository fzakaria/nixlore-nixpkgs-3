From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Samba: fix missing dependencies for building sambaFull
Date: Thu, 11 Jun 2015 14:15:32 +0000
Message-ID: <8269.c111151149@nixpkgs.nixlore.dev>
In-Reply-To: <8269@nixpkgs.nixlore.dev>
References: <8269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8269#issuecomment-111151149
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew! I don't really know what they are needed for. But apparently sambaFull, especially the kerberos related stuff, wouldn't build without it.
