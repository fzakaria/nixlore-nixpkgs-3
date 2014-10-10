From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use "pipefail" in setup.sh
Date: Fri, 10 Oct 2014 11:13:45 +0000
Message-ID: <4453.c58642135@nixpkgs.nixlore.dev>
In-Reply-To: <4453@nixpkgs.nixlore.dev>
References: <4453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4453#issuecomment-58642135
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's just enable it globally. There are probably few places where a failing pipe should be ignored.
