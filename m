From: "mfiano" <mfiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-gpt-auto-generator fails when switching configurations
Date: Sat, 03 Mar 2018 12:24:08 +0000
Message-ID: <35681.c370143785@nixpkgs.nixlore.dev>
In-Reply-To: <35681@nixpkgs.nixlore.dev>
References: <35681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35681#issuecomment-370143785
X-GitHub-Login: mfiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also experience this. As such I cannot update the initrd and have to manually mount my root partition in a rescue shell via a kernel parameter.
