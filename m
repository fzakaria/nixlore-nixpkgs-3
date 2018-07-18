From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Wed, 18 Jul 2018 09:17:35 +0000
Message-ID: <43473.c405866824@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-405866824
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that v4.14.56 does *not* include the patch mentioned above (https://marc.info/?l=linux-ext4&m=153178285402937&w=2) yet. But based on the description it sounds like it could be the same underlying issue. (And it also mentions that the problem is basically some race condition which should explain why it is intermittent).
