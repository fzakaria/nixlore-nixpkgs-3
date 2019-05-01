From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Changelog meta entry
Date: Wed, 01 May 2019 22:31:04 +0000
Message-ID: <60371.c488463397@nixpkgs.nixlore.dev>
In-Reply-To: <60371@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371#issuecomment-488463397
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the current plan us to assume that as `homepage` and `changelog` can be lists of alternatives, `[]` means that we looked for a page but found nothing. Right now there is no need to document it; once some tooling starts demanding these attributes, we will document it in a place that makes the most sense in the new context.

(The current PR will be squash-merged as-is)
