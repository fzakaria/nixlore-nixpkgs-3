From: "fritz-k" <fritz-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdirsyncer fails to sync
Date: Thu, 04 Apr 2019 18:30:24 +0000
Message-ID: <58563.c480012294@nixpkgs.nixlore.dev>
In-Reply-To: <58563@nixpkgs.nixlore.dev>
References: <58563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58563#issuecomment-480012294
X-GitHub-Login: fritz-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here. Was there any reason to go for an alpha release except for the issue referenced in #33050? If not, a downgrade to 0.16.7 should be fine, since the original bug is still open and probably won't be fixed for a while without anyone maintaining vdirsyncer.
