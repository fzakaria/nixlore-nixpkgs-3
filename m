From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd prevents interface renaming from working
Date: Mon, 20 Aug 2018 07:42:56 +0000
Message-ID: <45346.c414226075@nixpkgs.nixlore.dev>
In-Reply-To: <45346@nixpkgs.nixlore.dev>
References: <45346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45346#issuecomment-414226075
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we just throw an `ExecStartPre = "udevadm settle"` at it?
