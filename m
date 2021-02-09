From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Random test failures in nixos.tests.boot.biosUsb
Date: Tue, 09 Feb 2021 13:51:59 +0000
Message-ID: <15690.c775952028@nixpkgs.nixlore.dev>
In-Reply-To: <15690@nixpkgs.nixlore.dev>
References: <15690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15690#issuecomment-775952028
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we just disable it? I'm not sure how to solve this other than not using the usb emulation of qemu that we're using right now.
