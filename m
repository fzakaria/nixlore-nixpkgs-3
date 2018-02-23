From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy service: logging output
Date: Fri, 23 Feb 2018 04:45:08 +0000
Message-ID: <16905.c367908430@nixpkgs.nixlore.dev>
In-Reply-To: <16905@nixpkgs.nixlore.dev>
References: <16905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16905#issuecomment-367908430
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not an issue with caddy but with systemd/journald unfortuntely. I've seen similar issues with other services sometimes but wasn't able to find out what causes this. We cannot fix this and have to wait for a fix in systemd. We recently bumped systemd to 237, maybe it's fixed.

Closing for the meantime due to its age.
