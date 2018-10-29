From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: patch missing udev option
Date: Mon, 29 Oct 2018 09:46:43 +0000
Message-ID: <49367.c433847523@nixpkgs.nixlore.dev>
In-Reply-To: <49367@nixpkgs.nixlore.dev>
References: <49367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49367#issuecomment-433847523
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil you could try `getfacl /dev/uinput` without your chmod to see if your user is in the list
