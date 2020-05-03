From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Sun, 03 May 2020 04:31:32 +0000
Message-ID: <86281.c623052500@nixpkgs.nixlore.dev>
In-Reply-To: <86281@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281#issuecomment-623052500
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I thought you meant it still gave the ssl error. I've updated this to use the proper fix, so it might work now, but I think this is a separate issue with gtk webkit not detecting the supported features of your desktop environment.
