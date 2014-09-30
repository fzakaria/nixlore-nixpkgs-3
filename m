From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Tue, 30 Sep 2014 07:39:26 +0000
Message-ID: <4299.c57277743@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57277743
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to say, note that `popen()` and `system()` use /bin/sh afaik. Something may break.
