From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_cli does not work out of the box with live CDs
Date: Tue, 08 Apr 2014 22:06:39 +0000
Message-ID: <1204.c39907752@nixpkgs.nixlore.dev>
In-Reply-To: <1204@nixpkgs.nixlore.dev>
References: <1204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1204#issuecomment-39907752
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks liveCD evaluation with `user controlled wpa_supplicant needs explicit networking.wireless.interfaces`.
