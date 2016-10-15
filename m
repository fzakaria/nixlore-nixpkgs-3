From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Sat, 15 Oct 2016 23:55:57 +0000
Message-ID: <18067.c254018457@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-254018457
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley have you done stdenv builds with it turned on? I think it'll generally be fine later in the build but the stdenv build seems to fail miserably with sandbox turned on. Trying to look into it in the next few days.
