From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Mon, 28 Jan 2019 11:08:56 +0000
Message-ID: <54625.c458088253@nixpkgs.nixlore.dev>
In-Reply-To: <54625@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#issuecomment-458088253
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr This is x86 only so, no. And I am not sure how well you can emulated mixed EFI systems with qemu in general.

@Infinisil I uploaded the correct patch now. Any feedback is welcome.
