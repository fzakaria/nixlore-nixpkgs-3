From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable part of version instead of pname
Date: Tue, 16 Feb 2021 00:02:36 +0000
Message-ID: <68518.c779500646@nixpkgs.nixlore.dev>
In-Reply-To: <68518@nixpkgs.nixlore.dev>
References: <68518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-779500646
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About this issue. I am confused.

Sometimes we have a software like DWM, with a numbered official version and a git version both maintained by us. They differ by pname, not merely by version.

On the other hand, we use `version = unstable-${fancy-date}` in other cases like this.

What convention we should follow, after all?
