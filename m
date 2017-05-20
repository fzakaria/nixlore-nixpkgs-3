From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql inconsistent dataDir setting
Date: Sat, 20 May 2017 10:05:16 +0000
Message-ID: <17998.c302863717@nixpkgs.nixlore.dev>
In-Reply-To: <17998@nixpkgs.nixlore.dev>
References: <17998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17998#issuecomment-302863717
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps only (auto)move if old and new directory is on the same filesystem?
