From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obnam: removed
Date: Fri, 03 Aug 2018 22:07:18 +0000
Message-ID: <44422.c410388847@nixpkgs.nixlore.dev>
In-Reply-To: <44422@nixpkgs.nixlore.dev>
References: <44422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44422#issuecomment-410388847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should simply remove backup software from our repo. While people should certainly not do any new backups using obnam, there are probably still people relying on it for restoring their old ones. Therefore, I vote to revert this change. We might want to mark obnam as broken or insecure and provide a link to the [announcement](https://blog.liw.fi/posts/2017/08/13/retiring_obnam/).
