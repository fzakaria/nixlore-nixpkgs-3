From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upstream `pkgs/servers/mail/opensmtpd/proc_path.diff`
Date: Wed, 16 Jan 2019 16:08:34 +0000
Message-ID: <54045.c454836303@nixpkgs.nixlore.dev>
In-Reply-To: <54045@nixpkgs.nixlore.dev>
References: <54045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54045#issuecomment-454836303
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license issue was just the current patch being under NixOS's MIT-with-exception and OpenSMTPD being under some weird mix of BSD licenses ; so it was basically me asking “is it OK with you (who wrote the patch) if I try to upstream?”.

But the link you sent appears to mean the patch won't be upstream-able as-is, and thus we'll need some more work to make it into something properly configurable… I'll be adding a link around the `proc_path.diff` pointing to this issue so as to point to why this isn't upstream (yet) :)
