From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: split into common, flashback and 3
Date: Mon, 21 Jan 2019 11:57:03 +0000
Message-ID: <54415.c456049671@nixpkgs.nixlore.dev>
In-Reply-To: <54415@nixpkgs.nixlore.dev>
References: <54415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54415#issuecomment-456049671
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this to have any effect, we will need to extract the session files from `gnome-session`, similarly to how we do it for `gnome-flashback` package.
