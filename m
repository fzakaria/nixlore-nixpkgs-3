From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Mon, 16 Oct 2023 05:59:54 +0000
Message-ID: <3702.c1763781652@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1763781652
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe I missed something but if I do not persist the folder `/var/lib/systemd/linger`, lingering does not persist either on my setup. As far as I understand your replies, this behavior is unexpected because activation scripts are run during boot.

If you want, I can do more tests or create a separate issue.
