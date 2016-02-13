From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 13 Feb 2016 16:22:38 +0000
Message-ID: <7701.c183698697@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-183698697
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

I took another look at the Python 2 problem and looks like simply https://github.com/dezgeg/nixpkgs/commit/d1b55c1e09dcf2f9febe1cf244a51b9e37fd7148 could solve it. I didn't even build-test it on any platform yet but I can try during the week if nobody beats me to it.
