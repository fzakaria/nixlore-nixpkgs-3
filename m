From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: only link build deps into build script
Date: Thu, 12 Mar 2020 14:23:44 +0000
Message-ID: <82404.c598215080@nixpkgs.nixlore.dev>
In-Reply-To: <82404@nixpkgs.nixlore.dev>
References: <82404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82404#issuecomment-598215080
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I have added a test. Did you means something like this? Or really a single dependent create with feature gating for the constant.
