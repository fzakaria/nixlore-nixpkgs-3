From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security: integrate pam_mount into PAM of NixOS
Date: Sat, 04 Jul 2015 14:47:00 +0000
Message-ID: <8602.c118517632@nixpkgs.nixlore.dev>
In-Reply-To: <8602@nixpkgs.nixlore.dev>
References: <8602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8602#issuecomment-118517632
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user login password is taken for opening, e.g., a LUKS device mapper. The device mapper would be expected to be created with the corresponding user login password. That is, no separate password has to be specified.
