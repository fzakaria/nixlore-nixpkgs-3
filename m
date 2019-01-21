From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibmm: fix darwin build
Date: Mon, 21 Jan 2019 17:54:08 +0000
Message-ID: <54428.c456155190@nixpkgs.nixlore.dev>
In-Reply-To: <54428@nixpkgs.nixlore.dev>
References: <54428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54428#issuecomment-456155190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not see logs for `gtk3-x11` or `gtk2-x11`. Maybe we should just use Cocoa GTK on Darwin.
