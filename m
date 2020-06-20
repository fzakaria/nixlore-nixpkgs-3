From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Sat, 20 Jun 2020 18:44:23 +0000
Message-ID: <85576.r434446433@nixpkgs.nixlore.dev>
In-Reply-To: <85576@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#pullrequestreview-434446433
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the changes!

Looks almost good to go. It looks like you accidentally used `name` in place of `pname`. Also one small comment about the ordering in `src`.
