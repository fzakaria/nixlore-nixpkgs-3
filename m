From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-modules: 2.6.3 -> 2.8.0
Date: Mon, 29 Aug 2016 09:39:28 +0000
Message-ID: <18072.c243079565@nixpkgs.nixlore.dev>
In-Reply-To: <18072@nixpkgs.nixlore.dev>
References: <18072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18072#issuecomment-243079565
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change, these builds fail:
- lttng-modules-2.8.0-4.8-rc3
- lttng-modules-2.8.0-3.18.0

But without this change, these builds fail:
- lttng-modules-2.6.3-4.8-rc3
- lttng-modules-2.6.3-4.6.7
- lttng-modules-2.6.3-4.7.2

I'm merging.
