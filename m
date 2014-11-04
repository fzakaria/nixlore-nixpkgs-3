From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel security: set nx bit on module ro segments.
Date: Tue, 04 Nov 2014 09:27:27 +0000
Message-ID: <4757.c61613310@nixpkgs.nixlore.dev>
In-Reply-To: <4757@nixpkgs.nixlore.dev>
References: <4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4757#issuecomment-61613310
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Such protection may interfere with run-time code patching and dynamic kernel tracing - and they might also protect against certain classes of kernel exploits. If in doubt, say "N"`

Before enabling at least jit compilers like v8 must be tested.
