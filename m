From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moved myhostname before dns in nsswitch
Date: Tue, 27 Jan 2015 22:02:03 +0000
Message-ID: <6004.c71737190@nixpkgs.nixlore.dev>
In-Reply-To: <6004@nixpkgs.nixlore.dev>
References: <6004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6004#issuecomment-71737190
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a long time looking at a similar symptom, and came up with `networking.dnsSingleRequest`.
