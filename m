From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sat, 09 May 2020 11:46:54 +0000
Message-ID: <87369.r408642096@nixpkgs.nixlore.dev>
In-Reply-To: <87369@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#pullrequestreview-408642096
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've left a review on the module part of this PR. I'll leave package review to someone else.

I hope my comments are helpful, though I don't know anything about this software so it's very likely some of the assumptions I have made are incorrect.

After a quick look at the website it looks like plugins are a big part of this application and I'm wondering how they will be handled.
