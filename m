From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 60.8.0 -> 68.0
Date: Thu, 05 Sep 2019 11:29:54 +0000
Message-ID: <67754.c528320683@nixpkgs.nixlore.dev>
In-Reply-To: <67754@nixpkgs.nixlore.dev>
References: <67754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67754#issuecomment-528320683
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I missed that you applied the workaround.  I (now) do not need to use the `-P` step for `thunderbird` (without `-bin`).  I suspect `thunderbird-bin` requires it in my case because it's really considered a different version?
