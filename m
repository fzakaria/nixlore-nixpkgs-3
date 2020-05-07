From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: fix enableSystemd=false build
Date: Thu, 07 May 2020 17:49:29 +0000
Message-ID: <87200.r407700992@nixpkgs.nixlore.dev>
In-Reply-To: <87200@nixpkgs.nixlore.dev>
References: <87200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87200#pullrequestreview-407700992
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please split in two commits: one that does the fix and another that does cleanup. Also, why is this PR removing the withStatic flag?
