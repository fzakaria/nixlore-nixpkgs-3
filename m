From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken 'lsp-plugins' prevents us from building 'pulseeffects' in current master
Date: Thu, 14 May 2020 16:40:57 +0000
Message-ID: <87819.c628753210@nixpkgs.nixlore.dev>
In-Reply-To: <87819@nixpkgs.nixlore.dev>
References: <87819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87819#issuecomment-628753210
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-bisect blames this issue on commit 3350c080e2944fa08c97109c8abd7edb4961cc12. This may not be accurate as there plenty of seemingly unrelated build errors at the time that might have hidden the true source of the build error while bisecting.

ping @FRidh
