From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNSCrypt project is closed.
Date: Mon, 08 Jan 2018 22:26:46 +0000
Message-ID: <33540.c356116657@nixpkgs.nixlore.dev>
In-Reply-To: <33540@nixpkgs.nixlore.dev>
References: <33540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33540#issuecomment-356116657
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not at all, I'm guessing it simply tries to use it because it is available in the build environment. A better solution is to convince it to not pick it up to begin with. (the daemon used to rely on it for plugins).
