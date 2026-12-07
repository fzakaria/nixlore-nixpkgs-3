From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog 5: dd-agent.service runs without enough privileges to get disk metrics
Date: Mon, 07 Dec 2026 15:46:43 +0000
Message-ID: <39811.c7487494845@nixpkgs.nixlore.dev>
In-Reply-To: <39811@nixpkgs.nixlore.dev>
References: <39811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39811#issuecomment-7487494845
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dd-agent module and package were removed in aa20ba5563ee (2022) in favour of services.datadog-agent.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
