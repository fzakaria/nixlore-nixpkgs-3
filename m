From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Thu, 23 Jan 2020 22:38:41 +0000
Message-ID: <76185.c577911206@nixpkgs.nixlore.dev>
In-Reply-To: <76185@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#issuecomment-577911206
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I didn't hear back from Mediatek (sent multiple mails to different people), I guess they are fine with the current license terms.

@pmiddend Please take a look at the changes to the Makefile in xow v0.3. I've extracted some of the hardcoded paths to variables which should make the packaging much easier for you.
