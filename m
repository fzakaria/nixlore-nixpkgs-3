From: "adrianparvino" <adrianparvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support wrapping a file system under LUKS
Date: Tue, 29 Jan 2019 16:02:34 +0000
Message-ID: <54494.c458597029@nixpkgs.nixlore.dev>
In-Reply-To: <54494@nixpkgs.nixlore.dev>
References: <54494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54494#issuecomment-458597029
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Thanks! I'll get back to this PR soon.
On another repo[1], I extracted the shell script from wrap-luks.nix, allowing people to call it without Nix, albeit requiring root(though can be circumvented with qemu, such as what the patch does from the start.); alternatively, I made it so that you can override the passphrase using .overrideDerivation.

[1] https://github.com/adrianparvino/NixOSEncryptedLiveCD/commit/a57c778127d11476f5f60633e6dc8594568e9db2
