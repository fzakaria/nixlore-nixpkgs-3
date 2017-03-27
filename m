From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Volume control with media keys not working for regular user account.
Date: Mon, 27 Mar 2017 06:18:36 +0000
Message-ID: <24297.c289363400@nixpkgs.nixlore.dev>
In-Reply-To: <24297@nixpkgs.nixlore.dev>
References: <24297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24297#issuecomment-289363400
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulseaudio might be complicating the situation, but I don't really know.  Binding the keys to `amixer set Master 8%-` works for me well.
