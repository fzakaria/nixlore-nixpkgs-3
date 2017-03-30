From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors with fwupd
Date: Thu, 30 Mar 2017 13:52:27 +0000
Message-ID: <24376.c290417168@nixpkgs.nixlore.dev>
In-Reply-To: <24376@nixpkgs.nixlore.dev>
References: <24376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24376#issuecomment-290417168
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, there are a bunch of files in `${fwupd}/etc/pki` that should be linked in.
