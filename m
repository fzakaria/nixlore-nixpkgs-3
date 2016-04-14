From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Search path fixes
Date: Thu, 14 Apr 2016 12:44:35 +0000
Message-ID: <14658.c209920029@nixpkgs.nixlore.dev>
In-Reply-To: <14658@nixpkgs.nixlore.dev>
References: <14658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14658#issuecomment-209920029
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be precise, a function that iterates over a list using `head`/`tail` will have O(n^2) memory and time complexity.
