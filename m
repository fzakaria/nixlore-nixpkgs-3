From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volctl: init at 0.6.2
Date: Thu, 19 Dec 2019 15:14:58 +0000
Message-ID: <75949.c567530771@nixpkgs.nixlore.dev>
In-Reply-To: <75949@nixpkgs.nixlore.dev>
References: <75949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75949#issuecomment-567530771
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about making `pavucontrol` a dependency, because it is optional. The mixer can be set in the preferences dialog. But the source has a reference to `/usr/bin/pavucontrol`

Maybe changing it just to `pavucontrol` (without the directory) and expect that it can be found in `$PATH` would be a better solution.

@worldofpeace what do you think about this?
