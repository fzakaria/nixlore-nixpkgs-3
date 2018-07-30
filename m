From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Switch to schedutil governor
Date: Mon, 30 Jul 2018 17:48:31 +0000
Message-ID: <42330.c408951177@nixpkgs.nixlore.dev>
In-Reply-To: <42330@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330#issuecomment-408951177
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned above, `schedutil` cannot be built as a module.
Not sure how we should proceed with this. Any suggestions?
Set `CPU_FREQ_GOV_SCHEDUTIL` but not `CPU_FREQ_DEFAULT_GOV_SCHEDUTIL` (if that is valid)?
