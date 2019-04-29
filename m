From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: support macOS
Date: Mon, 29 Apr 2019 04:34:08 +0000
Message-ID: <59846.c487449318@nixpkgs.nixlore.dev>
In-Reply-To: <59846@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846#issuecomment-487449318
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, I uploaded a new version which uses substituteInPlace. I don't have experience maintaining packages to know which is better. Let me know what you think about the substituteInPlace version compared to the old version (https://github.com/strager/nixpkgs/commit/700f99dd6236d8caba357569a2e265f53523c16d).
