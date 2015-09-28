From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken patch to nodejs-4-1 when building on Darwin
Date: Mon, 28 Sep 2015 17:43:23 +0000
Message-ID: <10095.c143817091@nixpkgs.nixlore.dev>
In-Reply-To: <10095@nixpkgs.nixlore.dev>
References: <10095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10095#issuecomment-143817091
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre You're right, that's probably because I have XCode installed and it compiled successfully on my system; but there's still some XCode bits left there.

But I don't really know what that Python script does, I think someone who knows this script can fix this more efficiently (@svanderburg probably).

If the fix for the new problem is easy, it's best to close this pull request; but if the total fix will take time, it's better to have a partially working solution than not-working one in my opinion.
