From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: merge wtih b2 and update to 0.4.4
Date: Sun, 06 Mar 2016 19:52:22 +0000
Message-ID: <13716.c192974083@nixpkgs.nixlore.dev>
In-Reply-To: <13716@nixpkgs.nixlore.dev>
References: <13716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13716#issuecomment-192974083
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for merging them, my one concern is the name of the executable. I know that a lot of distros such as Arch packaged the file under the name `backblaze-b2` as my package was named due to conflicts with boost. I was wondering what name setup.py used. If it is the `backblaze-b2` name there is no point keeping the backwards compat link.
