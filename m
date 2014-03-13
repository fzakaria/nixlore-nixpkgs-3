From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use upstream systemd unit files?
Date: Thu, 13 Mar 2014 21:06:09 +0000
Message-ID: <1936.c37586821@nixpkgs.nixlore.dev>
In-Reply-To: <1936@nixpkgs.nixlore.dev>
References: <1936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1936#issuecomment-37586821
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the reason, but until fairly recently (first with ca7805be9470d70ef1a9b2193e5db0237893acf8 and now with 691c0cd72e96cc6c75b46112c287b07bd571df26) you could only use upstream units if they were exactly right. Now with `baseUnit` we can probably use upstream units more often.
