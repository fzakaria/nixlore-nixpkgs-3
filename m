From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname disappears after starting DHCP
Date: Mon, 08 Apr 2019 14:41:36 +0000
Message-ID: <36878.c480860892@nixpkgs.nixlore.dev>
In-Reply-To: <36878@nixpkgs.nixlore.dev>
References: <36878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36878#issuecomment-480860892
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I realized when changing hostname, Xorg needs to authenticate it via login. So a reboot after changing `hostname` is needed for Xorg to authorize the new hostname.
