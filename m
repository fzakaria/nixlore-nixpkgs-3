From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative configuration of initrd networking
Date: Tue, 09 Feb 2016 19:35:02 +0000
Message-ID: <12800.c182023894@nixpkgs.nixlore.dev>
In-Reply-To: <12800@nixpkgs.nixlore.dev>
References: <12800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12800#issuecomment-182023894
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `ip=...` option is at least problematic since the same option is used by the kernel's IP autoconfiguration (which is not currently enabled in our kernels, though, but I might want to try that someday).
