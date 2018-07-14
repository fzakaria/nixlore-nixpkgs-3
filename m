From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: make lightdm the default
Date: Sat, 14 Jul 2018 09:53:01 +0000
Message-ID: <30890.c405012509@nixpkgs.nixlore.dev>
In-Reply-To: <30890@nixpkgs.nixlore.dev>
References: <30890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-405012509
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding an argument against SDDM in case that was still a candidate. SDDM is not efficient on server hardware: https://github.com/sddm/sddm/issues/323.
