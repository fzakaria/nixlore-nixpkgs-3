From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jekyll: 3.0.1 -> 3.4.1
Date: Sat, 04 Mar 2017 02:46:47 +0000
Message-ID: <23471.c284121241@nixpkgs.nixlore.dev>
In-Reply-To: <23471@nixpkgs.nixlore.dev>
References: <23471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23471#issuecomment-284121241
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic functionality works in my tests now. There is still a problem with building sites that depend on additional plugins (e.g. #20617), but it is there already and this PR has nothing to do with it.
