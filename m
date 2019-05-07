From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedille: fix hash
Date: Tue, 07 May 2019 23:22:36 +0000
Message-ID: <61028.c490289494@nixpkgs.nixlore.dev>
In-Reply-To: <61028@nixpkgs.nixlore.dev>
References: <61028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61028#issuecomment-490289494
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`docs/info/cedille-info-main.info` is part of the repository, but the texinfo patch required us to regenerate it. 
Since the new tag already includes the patch, and updated `info`, we can drop the docs generation.
