From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security: integrate pam_mount into PAM of NixOS
Date: Sat, 04 Jul 2015 21:47:15 +0000
Message-ID: <8602.c118557091@nixpkgs.nixlore.dev>
In-Reply-To: <8602@nixpkgs.nixlore.dev>
References: <8602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8602#issuecomment-118557091
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, there is no extra password prompt, at least as far as I can tell. The password is passed on from, e.g., the authentication module of the PAM system.
