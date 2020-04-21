From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Tue, 21 Apr 2020 21:42:55 +0000
Message-ID: <85640.c617429882@nixpkgs.nixlore.dev>
In-Reply-To: <85640@nixpkgs.nixlore.dev>
References: <85640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85640#issuecomment-617429882
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl The wrapper was added to ensure purity, so that the language server isn't dependent on the environment, and fully functionally without having to install additional packages. Why is this a problem?
