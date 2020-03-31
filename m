From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Improve documentation
Date: Tue, 31 Mar 2020 09:42:34 +0000
Message-ID: <83529.c606514824@nixpkgs.nixlore.dev>
In-Reply-To: <83529@nixpkgs.nixlore.dev>
References: <83529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83529#issuecomment-606514824
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the typo.
Limited the length of documentation to 80 chars (except a few lines which are output
of bash shell.
Added the warning about the passphrase and used passCommand in all other examples.
