From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix grub for "nodev" targets.
Date: Sat, 18 Apr 2015 17:13:35 +0000
Message-ID: <7443.c94184194@nixpkgs.nixlore.dev>
In-Reply-To: <7443@nixpkgs.nixlore.dev>
References: <7443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7443#issuecomment-94184194
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realistically this should be a value of "neither" for it to make sense logically. It should give you the same behavior and even prevent any attempted installations of grub for nodev. Unless there is a case where a device is detected and neither of the targets are specified.
