From: "bugQ" <bugQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Wed, 15 Jan 2020 22:31:48 +0000
Message-ID: <63489.c574888040@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-574888040
X-GitHub-Login: bugQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agree, it seems strange to close this, even if there is nothing to be done at the moment.  also here to mention that since upgrading to 19.09 my machine produced hundreds of baloo coredumps every startup, thrashing my CPU and disk.

that is, until i found that ksystemsettings does in fact let you disable baloo now.  it's the Enable File Search checkbox on the Search pane.  hope this saves somebody else from nightmares
