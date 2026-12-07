From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers run as one-shot always restart despite positive exit status
Date: Mon, 07 Dec 2026 11:05:32 +0000
Message-ID: <73114.c7480019661@nixpkgs.nixlore.dev>
In-Reply-To: <73114@nixpkgs.nixlore.dev>
References: <73114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73114#issuecomment-7480019661
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`virtualisation.oci-containers` (the successor of `docker-containers`) now uses `Restart = "on-failure"`, so a container exiting with status 0 is no longer restarted.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
