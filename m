From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace unrar with unarchiver
Date: Mon, 03 Apr 2017 08:04:04 +0000
Message-ID: <16868.c291074504@nixpkgs.nixlore.dev>
In-Reply-To: <16868@nixpkgs.nixlore.dev>
References: <16868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16868#issuecomment-291074504
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for one, the commands differ, in both name and accepted arguments/cli logic, so any tool relying on unrar as a command cant use it at all,

so a well versed user may be able to use it on the cli, but any other program expecting unrar cant

unar is strictly an alternative, not a replacement
