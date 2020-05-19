From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Tue, 19 May 2020 11:07:57 +0000
Message-ID: <75435.c630749846@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-630749846
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should switch the dependency from `openpam` to `linux-pam` in `libpam-wrapper` then ? I thought they were interchangeable seamlessly, it seems not.
