From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XMonad results in hash mismatch on nixos-install 18.03.132217
Date: Sat, 05 May 2018 08:25:10 +0000
Message-ID: <39857.c386789462@nixpkgs.nixlore.dev>
In-Reply-To: <39857@nixpkgs.nixlore.dev>
References: <39857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39857#issuecomment-386789462
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix error means that hash of a NAR didn't match the expected value.  I don't know how it's happened, possibly some random corruption that didn't re-occur on later corresponding NAR.
