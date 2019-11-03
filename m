From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: change order of lines in pam_mount.conf
Date: Sun, 03 Nov 2019 16:31:29 +0000
Message-ID: <72664.c549154811@nixpkgs.nixlore.dev>
In-Reply-To: <72664@nixpkgs.nixlore.dev>
References: <72664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72664#issuecomment-549154811
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. We always want to give manual configuration higher precedence over preset configuration.
