From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Mon, 07 Oct 2019 12:19:27 +0000
Message-ID: <70548.c538982519@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-538982519
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar experience on Fedora. It didn't find my swap while booting from initrams and before switching to new root filesystem. Another possible reason might be silent kernel crash at a booting stage. So, this might be specific to your setup. You'll need more debugging to find a real cause.
