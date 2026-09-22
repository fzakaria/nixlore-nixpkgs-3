From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Tue, 22 Sep 2026 12:43:27 +0000
Message-ID: <445146.c5776722634@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#issuecomment-5776722634
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260922124327.7AkWPwgf-vb4L3EwFaOge0SUn3ESBRvlLUaYx751YK8@z>

> Systemd needs env vars inconsistently on both services and CLI tools, and the reviewer disagreed with global env vars and instead suggested a localectl wrapper, which I never got around to implementing because I disagreed and thought it was a bad idea, and have just been carrying this patch to my local nixpkgs since then

I see, thanks for the answer!
