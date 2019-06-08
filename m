From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Sat, 08 Jun 2019 16:19:21 +0000
Message-ID: <60833.c500137032@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#issuecomment-500137032
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one more option I'd like to try to avoid a rebuild which is to copy the contents of the chromium package (rather than create symlinks) and then re-run the necessary patchelf. I think that would work but I haven't had time to try it.
