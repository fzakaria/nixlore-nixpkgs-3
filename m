From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Sat, 23 May 2015 06:39:06 +0000
Message-ID: <7902.c104853710@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-104853710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you seem not to get that "critical" error, so perhaps it's really pam what's the biggest problem: on an older nixpkgs I have neither that "critical" no "pam_putenv" stuff in logs.
