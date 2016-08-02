From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acct: only build on linux
Date: Tue, 02 Aug 2016 00:40:52 +0000
Message-ID: <17434.c236755084@nixpkgs.nixlore.dev>
In-Reply-To: <17434@nixpkgs.nixlore.dev>
References: <17434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17434#issuecomment-236755084
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, that makes a lot more sense. I skimmed the description and saw linux accounting software and thought it was for keeping track of my finances, so it made less sense to me that it wouldn't work on darwin. Looking a little more carefully, I see it's process accounting and what you're saying makes a lot more sense.

Thanks for the clarification!
