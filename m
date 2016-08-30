From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cargo has incorrect hash
Date: Tue, 30 Aug 2016 08:14:52 +0000
Message-ID: <18102.c243366116@nixpkgs.nixlore.dev>
In-Reply-To: <18102@nixpkgs.nixlore.dev>
References: <18102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18102#issuecomment-243366116
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie Please calm done. Everyone here tries to do it's best. We're all working in our free time on this.

We'll have to investigate this hash-change some more. The original hash definitely worked, so we have to check if there's an impurity that caused the hash to change on your machine. We saw this with other packages before.
