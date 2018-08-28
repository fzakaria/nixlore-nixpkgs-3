From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: fwupdx64.efi is improperly wrapped
Date: Tue, 28 Aug 2018 19:26:03 +0000
Message-ID: <45715.c416710515@nixpkgs.nixlore.dev>
In-Reply-To: <45715@nixpkgs.nixlore.dev>
References: <45715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45715#issuecomment-416710515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is quite bad. We will need to fix `wrapGAppsHook`.
