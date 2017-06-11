From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium won't start under hardened profile
Date: Sun, 11 Jun 2017 06:02:06 +0000
Message-ID: <26511.c307608876@nixpkgs.nixlore.dev>
In-Reply-To: <26511@nixpkgs.nixlore.dev>
References: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511#issuecomment-307608876
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use `sysctl` to lift the limit on user namespaces from 0 to 3,
Chromium appears to work without any intervention for BPF.

Perhaps there might be a way to disable user namespaces for all but
select programs.
