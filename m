From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service not started
Date: Tue, 18 Oct 2016 20:17:51 +0000
Message-ID: <19409.c254626557@nixpkgs.nixlore.dev>
In-Reply-To: <19409@nixpkgs.nixlore.dev>
References: <19409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19409#issuecomment-254626557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful info from the duplicate issue:

> The relevant change appears to be changing After=network-interfaces.target to After=network.target. I don't know what this does, or what this is supposed to do, but the effect seems to be that it stops wpa_supplicant from starting.
