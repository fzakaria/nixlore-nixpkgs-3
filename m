From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: init at 1.0.7
Date: Mon, 30 Nov 2020 08:05:08 +0000
Message-ID: <67569.c735623681@nixpkgs.nixlore.dev>
In-Reply-To: <67569@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569#issuecomment-735623681
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This took me far too much time compared to what I play of it. I'll close this PR. Anyone is free to continue this if they want (the main problem is patching the save directory). The code that seem to be used to save stuff are in the Platform.c file. They seem to use standard glibc function.
