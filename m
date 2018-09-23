From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plan9 bin paths seem incorrectly configured
Date: Sun, 23 Sep 2018 12:34:36 +0000
Message-ID: <46889.c423813345@nixpkgs.nixlore.dev>
In-Reply-To: <46889@nixpkgs.nixlore.dev>
References: <46889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46889#issuecomment-423813345
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out the correct way to do this is to use the `9` command to launch something from plan9port, e.g., `9 acme`.
