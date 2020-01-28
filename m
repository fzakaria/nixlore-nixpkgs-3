From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: do not overlay OUT_PATH on src/
Date: Tue, 28 Jan 2020 14:26:14 +0000
Message-ID: <78706.c579270390@nixpkgs.nixlore.dev>
In-Reply-To: <78706@nixpkgs.nixlore.dev>
References: <78706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78706#issuecomment-579270390
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also fix #74071. Just hoping that nothing depends on the old, odd behavior. Good luck! :)
